"""
Design Space Exploration (DSE) pour NoC 8x8 + MatMul HLS
=========================================================

Explore les paramètres du AXI Crossbar (stratégie, pipelining, outstanding
transactions, data width, clock), du HLS matmul (pipeline II, unroll) et
des MicroBlaze (caches, FPU, barrel shifter).

Architecture (après create_design.tcl) — NoC toujours plein (8 SI):
  Zynq PS ARM Cortex-A9
    ├── M_AXI_GP0 -> ps_axi_periph -> {crossbar S07, matmul_N/s_axi_control}
  MicroBlaze_0..M-1   -> axi_crossbar_0/S00..S(M-1)       (M = 1 ou 2)
  matmul_0..N-1       -> axi_crossbar_0/S(M)..S06          (N = 7 - M)
  axi_crossbar_0/S07  = Zynq PS ARM (réservé)
  axi_crossbar_0/M00..M07 -> 8x axi_bram_ctrl -> 8x blk_mem_gen

Flow DSE:
  1. [Optionnel] Re-synthétiser matmul HLS avec différents paramètres
  2. Configurer le crossbar avec les paramètres du point de design
  3. Lancer synthèse Vivado -> extraire utilisation + timing
  4. [Optionnel] Lancer simulation -> extraire latences transactions
  5. Collecter les métriques, scorer, trouver le front de Pareto

Usage:
  python dse_noc.py --vivado "C:/Xilinx/Vivado/2019.1/bin/vivado.bat" --mode synth
  python dse_noc.py --vivado "C:/Xilinx/Vivado/2019.1/bin/vivado.bat" --mode full
  python dse_noc.py --mode hls-only --vitis-hls "C:/Xilinx/Vivado/2019.1/bin/vivado_hls.bat"
"""

import subprocess
import json
import csv
import os
import re
import sys
import shutil
import itertools
import argparse
import time
import threading
import random
from pathlib import Path
from datetime import datetime
from dataclasses import dataclass, asdict, fields
from typing import Optional, List, Dict, Tuple

try:
    import serial
except ImportError:
    serial = None  # pyserial optionnel, requis pour le mode board

# =============================================================================
# Configuration de l'espace de design
# =============================================================================

# Paramètres du AXI Crossbar / NoC
# Le NoC est toujours plein: 7 masters + ARM PS = 8 slave ports
# num_matmul = 7 - num_microblaze (dérivé automatiquement)
#
# Espace restreint "all-resources" : maximiser l'utilisation de la ZedBoard
#   Zynq-7020: 53200 LUT, 106400 FF, 140 BRAM, 220 DSP
#   -> 1 MB + 6 matmul = max DSP + LUT
#   -> max caches + FPU = max BRAM + DSP supplémentaires
#   -> full crossbar + pipeline regs = max FF
#   -> data_width=32 uniquement (64 incompatible avec axi_bram_ctrl 32b)
NOC_DESIGN_SPACE = {
    "topology": ["hierarchical","shared_sc"],

    # Explore without MB (7 matmul) and with 1 MB (6 matmul)
    "num_microblaze": [1],

    # MB parameters (canonicalized when num_microblaze=0)
    "mb_icache_kb": [0],
    "mb_dcache_kb": [0, 16],
    "mb_fpu": [0],
    "mb_barrel": [0],

    # AXI crossbar strategy
    "strategy": [0, 1, 2],

    # Pipeline registers: 1=FWD, 8=FULL
    "r_register": [1, 8],
    "w_register": [1, 8],

    # Outstanding transactions (moderate/aggressive)
    "write_acceptance": [2, 8],
    "read_acceptance":  [2, 8],

    # Outstanding on master ports (BRAM side)
    "write_issuing": [2, 8],
    "read_issuing":  [2, 8],

    # 32-bit only (BRAM controllers are 32-bit in create_design.tcl)
    "data_width": [32],

    # BRAM aperture per axi_bram_ctrl (KB). 8KB is baseline; larger values
    # increase BRAM usage and can be explored for buffering headroom.
    "bram_kb": [16, 32],

    # Clock period (7ns=143MHz, 10ns=100MHz)
    "clock_period": [7.0, 10.0],
}

HLS_DESIGN_SPACE = {
    # II=1 max throughput, II=2 compromise
    "pipeline_ii": [1],

    # Unroll factors
    "unroll_factor": [4],

    # Partition factors
    "partition_factor": [4],

    # HLS clock period (keep stable)
    "hls_clock_period": [8.0],

    # Tile dimension for tiled GEMM (validated path)
    "tile_size": [16],
}

# Search-efficiency guardrail:
# 32x32 tiles are only meaningful with enough BRAM aperture per bank.
MIN_BRAM_KB_FOR_TILE32 = 16

# Search-efficiency guardrail:
# points in this bucket were consistently LUT-overutilized on Zynq-7020.
STATIC_LUT_RISK_BRAM_KB = 32

@dataclass
class DesignPoint:
    """Un point dans l'espace de design."""
    config_id: str
    # NoC params
    topology: str = "flat"     # flat, shared_sc, hierarchical
    num_matmul: int = 2        # nb matmul_hls (dérivé: 7 - num_microblaze)
    num_microblaze: int = 1    # nb MicroBlaze (S00..)
    mb_icache_kb: int = 4
    mb_dcache_kb: int = 4
    mb_fpu: int = 0
    mb_barrel: int = 1
    strategy: int = 2
    r_register: int = 1
    w_register: int = 1
    write_acceptance: int = 2
    read_acceptance: int = 2
    write_issuing: int = 2
    read_issuing: int = 2
    data_width: int = 32
    bram_kb: int = 8
    clock_period: float = 10.0
    # HLS params
    pipeline_ii: int = 1
    unroll_factor: int = 8
    partition_factor: int = 8
    hls_clock_period: float = 10.0
    tile_size: int = 16          # Tile dimension for tiled GEMM (8/16/32)


@dataclass
class DesignMetrics:
    """Métriques collectées pour un point de design."""
    config_id: str
    status: str = "PENDING"
    # Timing
    synth_wns: float = 0.0      # Worst Negative Slack (synthèse)
    synth_tns: float = 0.0      # Total Negative Slack
    impl_wns: float = 0.0       # WNS post-implémentation
    impl_tns: float = 0.0
    fmax_mhz: float = 0.0       # Fréquence max atteinte
    # Resources
    lut_used: int = 0
    lut_avail: int = 53200
    ff_used: int = 0
    ff_avail: int = 106400
    bram_used: float = 0
    bram_avail: int = 140      # Block RAM Tiles (xc7z020)
    dsp_used: int = 0
    dsp_avail: int = 220
    # Utilisation %
    lut_pct: float = 0.0
    ff_pct: float = 0.0
    bram_pct: float = 0.0
    dsp_pct: float = 0.0
    # HLS spécifique
    hls_latency_best: int = 0
    hls_latency_worst: int = 0
    hls_lut: int = 0
    hls_ff: int = 0
    hls_bram: int = 0
    hls_dsp: int = 0
    hls_estimated_clock: float = 0.0
    # Simulation
    sim_total_time_ns: float = 0.0
    sim_max_txn_latency_ns: float = 0.0
    sim_errors: int = 0
    # Board execution (inference benchmark)
    board_total_cycles: int = 0
    board_total_us: float = 0.0       # Total parallel matmul time (µs)
    board_inference_us: float = 0.0   # Full inference time (µs)
    board_errors: int = 0
    board_status: str = ""            # OK, FAIL, SKIP
    # Power
    total_power_w: float = 0.0
    dynamic_power_w: float = 0.0
    # Scores
    area_score: float = 0.0
    perf_score: float = 0.0
    power_score: float = 0.0
    pareto_score: float = float('inf')


# =============================================================================
# Helpers
# =============================================================================

def safe_float(value, default: float = 0.0) -> float:
    if value is None:
        return default
    if isinstance(value, (int, float)):
        return float(value)
    s = str(value).strip()
    if not s:
        return default
    s = s.replace(",", "")
    try:
        return float(s)
    except ValueError:
        return default


def safe_int(value, default: int = 0) -> int:
    if value is None:
        return default
    if isinstance(value, int):
        return value
    if isinstance(value, float):
        return int(value)
    s = str(value).strip()
    if not s:
        return default
    s = s.replace(",", "")
    try:
        return int(float(s))
    except ValueError:
        return default

def parse_csv_metrics(csv_path: Path) -> dict:
    """Parse un CSV metric,value en dict."""
    metrics = {}
    if not csv_path.exists():
        return metrics
    with open(csv_path, 'r') as f:
        reader = csv.reader(f)
        next(reader, None)  # skip header
        for row in reader:
            if len(row) >= 2:
                key = row[0].strip()
                val = row[1].strip()
                if val == "":
                    metrics[key] = 0.0
                else:
                    parsed = safe_float(val, default=None)
                    metrics[key] = parsed if parsed is not None else val
    return metrics


def run_tcl(vivado_path: str, tcl_script: str, args: list = None,
            timeout: int = 3600, cwd: str = None) -> subprocess.CompletedProcess:
    """Execute un script TCL via Vivado batch."""
    cmd = [vivado_path, "-mode", "batch", "-source", tcl_script]
    if args:
        cmd.extend(["-tclargs"] + [str(a) for a in args])

    print(f"    CMD: {' '.join(cmd)}")
    # shell=True nécessaire sur Windows pour exécuter les .bat
    return subprocess.run(
        cmd,
        capture_output=True, text=True,
        timeout=timeout,
        cwd=cwd or str(Path(tcl_script).parent),
        shell=True
    )


def run_hls_tcl(hls_path: str, tcl_script: str, args: list = None,
                timeout: int = 3600, cwd: str = None) -> subprocess.CompletedProcess:
    """Execute un script TCL via Vitis/Vivado HLS (utilise -f au lieu de -mode batch)."""
    cmd = [hls_path, "-f", tcl_script]
    if args:
        cmd.extend([str(a) for a in args])

    print(f"    CMD: {' '.join(cmd)}")
    # shell=True nécessaire sur Windows pour exécuter les .bat
    return subprocess.run(
        cmd,
        capture_output=True, text=True,
        timeout=timeout,
        cwd=cwd or str(Path(tcl_script).parent),
        shell=True
    )


# =============================================================================
# DSE Engine principal
# =============================================================================

class NocDSE:
    """Orchestrateur du Design Space Exploration."""

    def __init__(self, args):
        self.base_dir = Path(__file__).parent.parent.resolve()
        self.tcl_dir = Path(__file__).parent / "tcl"
        self.results_dir = Path(__file__).parent / "results"
        self.results_dir.mkdir(parents=True, exist_ok=True)
        self.default_matmul_ip_repo = str(
            (self.base_dir / "matmul_hls" / "solution1" / "impl" / "ip").resolve()
        )

        self.vivado = args.vivado
        self.vitis_hls = getattr(args, 'vitis_hls', None)
        self.mode = args.mode
        self.max_points = getattr(args, 'max_points', None)
        self.dry_run = getattr(args, 'dry_run', False)
        self.search = getattr(args, 'search', 'nsga2')
        self.nsga_population = max(2, int(getattr(args, 'population', 8)))
        self.nsga_mutation_rate = float(getattr(args, 'mutation_rate', 0.2))
        self.nsga_crossover_rate = float(getattr(args, 'crossover_rate', 0.9))
        self.nsga_seed = int(getattr(args, 'seed', 42))

        # Board execution settings
        self.com_port = getattr(args, 'com_port', 'COM7')
        self.xsdk = getattr(args, 'xsdk', r'C:\Xilinx\SDK\2019.1\bin\xsdk.bat')
        self.xsct = str(Path(self.xsdk).parent / 'xsct.bat')
        self.xsdb = str(Path(self.xsdk).parent / 'xsdb.bat')

        self.all_points: List[DesignPoint] = []
        self.all_metrics: List[DesignMetrics] = []
        self.timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

        # Track current BD state to avoid re-running integration
        self._current_bd_state: Optional[tuple] = None
        self._active_hls_ip_repo: Optional[str] = None

    @staticmethod
    def _is_static_lut_risk(np: dict, hp: dict) -> bool:
        """Conservative static prune for combinations known to overflow LUTs."""
        return (
            np.get("num_matmul") == 6
            and np.get("num_microblaze") == 1
            and np.get("strategy") == 2
            and np.get("bram_kb", 8) >= STATIC_LUT_RISK_BRAM_KB
            and hp.get("partition_factor", 1) >= 8
            and hp.get("tile_size", 16) >= 16
        )

    # -------------------------------------------------------------------------
    # Génération des points de design
    # -------------------------------------------------------------------------

    def generate_noc_points(self) -> List[dict]:
        """Generate combinations of NoC parameters.

        NoC remains full: num_matmul = 7 - num_microblaze.
        """
        keys = list(NOC_DESIGN_SPACE.keys())
        values = list(NOC_DESIGN_SPACE.values())
        points = []
        seen = set()

        for combo in itertools.product(*values):
            p = dict(zip(keys, combo))
            p["num_matmul"] = 7 - p["num_microblaze"]

            # If no MicroBlaze is instantiated, MB tunables are irrelevant.
            if p["num_microblaze"] == 0:
                p["mb_icache_kb"] = 0
                p["mb_dcache_kb"] = 0
                p["mb_fpu"] = 0
                p["mb_barrel"] = 0
            # With a MicroBlaze present, at least one cache must be enabled.
            # Otherwise Vivado can expose no AXI master ports and BD creation fails.
            elif p["mb_icache_kb"] == 0 and p["mb_dcache_kb"] == 0:
                continue

            # For SmartConnect topology, crossbar-specific params are irrelevant.
            if p["topology"] == "shared_sc" and (
                p["strategy"] != 0 or p["r_register"] != 0
                or p["w_register"] != 0 or p["data_width"] != 32
            ):
                continue

            if p["strategy"] == 0 and (p["write_acceptance"] > 2 or p["read_acceptance"] > 2):
                continue

            if p["clock_period"] <= 7.0 and (p["r_register"] == 0 or p["w_register"] == 0):
                continue

            if p["num_matmul"] >= 6 and p["data_width"] == 64:
                continue

            key = tuple(sorted(p.items()))
            if key in seen:
                continue
            seen.add(key)
            points.append(p)

        # Sort to reduce expensive BD re-integrations.
        points.sort(key=lambda p: (
            p["topology"], p["num_microblaze"], p["mb_icache_kb"],
            p["mb_dcache_kb"], p["mb_fpu"], p["mb_barrel"], p["bram_kb"]
        ))
        return points
    def generate_hls_points(self) -> List[dict]:
        """Génère les combinaisons de paramètres HLS."""
        keys = list(HLS_DESIGN_SPACE.keys())
        values = list(HLS_DESIGN_SPACE.values())
        points = []
        for combo in itertools.product(*values):
            p = dict(zip(keys, combo))
            # Filtre: unroll=8 avec partition=1 n'a pas de sens
            if p["unroll_factor"] > p["partition_factor"]:
                continue
            points.append(p)
        return points

    def generate_design_points(self) -> List[DesignPoint]:
        """Generate all design points to explore."""

        if self.mode == "hls-only":
            hls_points = self.generate_hls_points()
            points = []
            for i, hp in enumerate(hls_points):
                dp = DesignPoint(config_id=f"hls_{i:04d}", **hp)
                points.append(dp)
            return points

        if self.mode == "noc-only":
            noc_points = self.generate_noc_points()
            points = []
            for i, np in enumerate(noc_points):
                dp = DesignPoint(config_id=f"noc_{i:04d}", **np)
                points.append(dp)
            return points

        if self.mode in ("full", "synth", "board"):
            noc_points = self.generate_noc_points()
            hls_points = self.generate_hls_points()

            points = []
            idx = 0
            for np in noc_points:
                for hp in hls_points:
                    # Prune low-value points early to save expensive evaluations.
                    if hp.get("tile_size", 16) == 32 and np.get("bram_kb", 8) < MIN_BRAM_KB_FOR_TILE32:
                        continue
                    if self._is_static_lut_risk(np, hp):
                        continue
                    merged = {**np, **hp}
                    dp = DesignPoint(config_id=f"full_{idx:04d}", **merged)
                    points.append(dp)
                    idx += 1

            return points

        return []
    def run_hls_synthesis(self, point: DesignPoint) -> dict:
        """Lance la synthèse HLS pour un point."""
        output_dir = self.results_dir / point.config_id / "hls"
        output_dir.mkdir(parents=True, exist_ok=True)

        if not self.vitis_hls:
            print("    [HLS] SKIP: pas de chemin vitis_hls")
            return {}

        if self.dry_run:
            print(f"    [HLS] DRY RUN: II={point.pipeline_ii} "
                  f"UNROLL={point.unroll_factor} PART={point.partition_factor}")
            return {"status": "DRY_RUN"}

        result = run_hls_tcl(
            self.vitis_hls,
            str(self.tcl_dir / "run_hls.tcl"),
            args=[point.partition_factor, point.pipeline_ii,
                  point.unroll_factor, str(output_dir),
                  point.hls_clock_period, point.tile_size],
            timeout=600
        )

        if result.returncode != 0:
            print(f"    [HLS] ERREUR (rc={result.returncode})")
            # Écrire le log d'erreur  
            with open(output_dir / "hls_error.log", 'w') as f:
                f.write(result.stdout + "\n" + result.stderr)
            return {"status": "FAIL"}

        metrics_path = output_dir / "hls_metrics.csv"
        metrics = parse_csv_metrics(metrics_path)
        required_metrics = (
            "latency_best", "latency_worst", "lut", "ff", "bram", "dsp", "estimated_clock"
        )
        if not metrics or any(k not in metrics for k in required_metrics):
            with open(output_dir / "hls_error.log", 'w') as f:
                f.write(result.stdout + "\n" + result.stderr)
                f.write(
                    f"\n[HLS] Missing metrics in {metrics_path}. "
                    f"Required: {', '.join(required_metrics)}\n"
                )
            return {"status": "FAIL"}

        # Primary location for packaged IP from Vitis HLS
        hls_ip_repo = output_dir / "matmul_prj" / "solution1" / "impl" / "ip"
        if not (hls_ip_repo / "component.xml").exists():
            # Fallback for alternate export locations
            alt_repo = output_dir / "ip_export"
            if (alt_repo / "component.xml").exists():
                hls_ip_repo = alt_repo
            else:
                with open(output_dir / "hls_error.log", 'a') as f:
                    f.write(
                        f"[HLS] IP repo not found. Expected {hls_ip_repo} "
                        f"or {alt_repo}\n"
                    )
                return {"status": "FAIL"}

        metrics["ip_repo"] = str(hls_ip_repo.resolve())
        return metrics

    def integrate_design(self, point: DesignPoint, matmul_ip_repo: Optional[str] = None) -> bool:
        """Relance create_design.tcl quand la topologie/config MicroBlaze/matmul change."""
        matmul_ip_repo = str(Path(matmul_ip_repo).resolve()) if matmul_ip_repo else self.default_matmul_ip_repo
        if not Path(matmul_ip_repo).exists():
            print(f"    [BD] ERREUR: matmul IP repo introuvable: {matmul_ip_repo}")
            return False
        bd_state = (
            point.topology,
            point.num_matmul,
            point.num_microblaze,
            point.mb_icache_kb,
            point.mb_dcache_kb,
            point.mb_fpu,
            point.mb_barrel,
            point.bram_kb,
            matmul_ip_repo,
        )
        if bd_state == self._current_bd_state:
            return True  # BD déjà dans le bon état

        print(
            f"    [BD] Re-intégration: topology={point.topology} matmul={point.num_matmul} "
            f"mb={point.num_microblaze} icache={point.mb_icache_kb}KB "
            f"dcache={point.mb_dcache_kb}KB fpu={point.mb_fpu} barrel={point.mb_barrel} "
            f"bram={point.bram_kb}KB "
            f"ip_repo={matmul_ip_repo}"
        )

        if self.dry_run:
            self._current_bd_state = bd_state
            return True

        # create_design.tcl creates a fresh project from scratch
        result = run_tcl(
            self.vivado,
            str(self.tcl_dir / "create_design.tcl"),
            args=[
                point.num_matmul,
                point.num_microblaze,
                point.mb_icache_kb,
                point.mb_dcache_kb,
                point.mb_fpu,
                point.mb_barrel,
                point.topology,
                matmul_ip_repo,
                point.bram_kb,
            ],
            timeout=600
        )
        if result.returncode != 0:
            print(f"    [BD] ERREUR intégration (rc={result.returncode})")
            log_dir = self.results_dir / "integration_errors"
            log_dir.mkdir(parents=True, exist_ok=True)
            with open(log_dir / f"integrate_mb{point.num_microblaze}_mm{point.num_matmul}.log", 'w') as f:
                f.write(result.stdout + "\n" + result.stderr)
            return False

        self._current_bd_state = bd_state
        return True

    def configure_noc(self, point: DesignPoint) -> bool:
        """Configure le crossbar avec les paramètres du point.

        Si le state MB/matmul a changé depuis le dernier point, relance
        create_design.tcl pour reconstruire le BD.
        """
        if self.dry_run:
            print(f"    [NOC] DRY RUN: topology={point.topology} "
                  f"num_matmul={point.num_matmul} "
                  f"strategy={point.strategy} "
                  f"R={point.r_register} W={point.w_register}")
            active_ip_repo = self._active_hls_ip_repo or self.default_matmul_ip_repo
            self._current_bd_state = (
                point.topology,
                point.num_matmul,
                point.num_microblaze,
                point.mb_icache_kb,
                point.mb_dcache_kb,
                point.mb_fpu,
                point.mb_barrel,
                point.bram_kb,
                active_ip_repo,
            )
            return True

        # Re-intégrer si le state MB/matmul a changé
        active_ip_repo = self._active_hls_ip_repo or self.default_matmul_ip_repo
        if not self.integrate_design(point, active_ip_repo):
            return False

        result = run_tcl(
            self.vivado,
            str(self.tcl_dir / "configure_crossbar.tcl"),
            args=[point.strategy, point.r_register, point.w_register,
                  point.write_acceptance, point.read_acceptance,
                  point.write_issuing, point.read_issuing,
                  point.data_width, point.clock_period,
                  point.topology],
            timeout=300
        )

        if result.returncode != 0:
            print(f"    [NOC] ERREUR configuration")
            log_dir = self.results_dir / "integration_errors"
            log_dir.mkdir(parents=True, exist_ok=True)
            with open(log_dir / f"configure_{point.config_id}.log", "w") as f:
                f.write(result.stdout + "\n" + result.stderr)
            print(f"    [NOC] Log: {log_dir / f'configure_{point.config_id}.log'}")
            return False
        return True

    def run_vivado_synth(self, point: DesignPoint,
                         generate_bitstream: bool = False) -> dict:
        """Lance synthèse + implémentation Vivado.
        Si generate_bitstream=True, génère aussi le bitstream + HDF."""
        output_dir = self.results_dir / point.config_id / "vivado"
        output_dir.mkdir(parents=True, exist_ok=True)

        if self.dry_run:
            print(f"    [SYNTH] DRY RUN (bitstream={generate_bitstream})")
            return {"status": "DRY_RUN"}

        tcl_args = [str(output_dir)]
        if generate_bitstream:
            tcl_args.append("1")

        result = run_tcl(
            self.vivado,
            str(self.tcl_dir / "run_synth.tcl"),
            args=tcl_args,
            timeout=10800 if generate_bitstream else 7200  # 3h avec bitstream
        )

        if result.returncode != 0:
            with open(output_dir / "synth_error.log", 'w') as f:
                log_txt = result.stdout + "\n" + result.stderr
                f.write(log_txt)
            if "ERROR: [Place 30-640]" in log_txt and "more Slice LUTs" in log_txt:
                return {"status": "LUT_OVERUTIL_FAIL"}
            return {"status": "FAIL"}

        return parse_csv_metrics(output_dir / "synth_metrics.csv")

    # -------------------------------------------------------------------------
    # Exécution sur board (mode board)
    # -------------------------------------------------------------------------

    def run_on_board(self, point: DesignPoint) -> dict:
        """Build + programme + exécute l'app TinyLLM sur ZedBoard.
        Capture le CSV UART entre DSE_CSV_BEGIN / DSE_CSV_END."""
        if serial is None:
            print("    [BOARD] ERROR: pyserial requis. pip install pyserial")
            return {"status": "NO_PYSERIAL"}

        output_dir = self.results_dir / point.config_id / "vivado"
        hdf_path = output_dir / "design.hdf"
        bit_path = output_dir / "design.bit"

        if not hdf_path.exists() or not bit_path.exists():
            print(f"    [BOARD] Pas de bitstream/HDF dans {output_dir}")
            return {"status": "NO_BITSTREAM"}

        if self.dry_run:
            print(f"    [BOARD] DRY RUN")
            return {"status": "DRY_RUN"}

        # --- 1. Build l'application via XSCT ---
        sdk_ws = self.results_dir / point.config_id / "sdk_ws"
        src_dir = self.base_dir / "dse" / "sw" / "tinyllm_app" / "src"

        # Ensure SDK workspace is clean (fix Windows file-lock / permission leftovers)
        if sdk_ws.exists():
            import stat
            def _on_rm_error(func, path, exc_info):
                # try to make the file writable and retry the remove
                try:
                    os.chmod(path, stat.S_IWRITE)
                    func(path)
                except Exception:
                    pass
            shutil.rmtree(sdk_ws, onerror=_on_rm_error)
        sdk_ws.mkdir(parents=True, exist_ok=True)

        print(f"    [BOARD] Build SDK: {sdk_ws}")
        build_result = subprocess.run(
            [self.xsct,
             str(self.tcl_dir / "build_app.tcl"),
             str(hdf_path), str(src_dir), str(sdk_ws), str(point.tile_size)],
            capture_output=True, text=True, timeout=1800, shell=True
        )
        if build_result.returncode != 0:
            log_path = output_dir / "sdk_build_error.log"
            with open(log_path, 'w') as f:
                f.write(build_result.stdout + "\n" + build_result.stderr)
            print(f"    [BOARD] BUILD FAIL -> {log_path}")
            return {"status": "BUILD_FAIL"}

        # Trouver l'ELF
        elf_path = sdk_ws / "tinyllm_app" / "Debug" / "tinyllm_app.elf"
        if not elf_path.exists():
            elf_path = sdk_ws / "tinyllm_app" / "Release" / "tinyllm_app.elf"
        if not elf_path.exists():
            # XSCT peut crasher silencieusement (Connection reset)
            # Copier SDK.log pour diagnostic
            sdk_log = sdk_ws / "SDK.log"
            if sdk_log.exists():
                import shutil as _sh
                _sh.copy2(str(sdk_log), str(output_dir / "sdk_build_error.log"))
                print(f"    [BOARD] SDK.log copié dans {output_dir / 'sdk_build_error.log'}")

            # Retry une fois (XSCT crash intermittent)
            print(f"    [BOARD] ELF introuvable, retry SDK build...")
            if sdk_ws.exists():
                shutil.rmtree(str(sdk_ws), ignore_errors=True)
            sdk_ws.mkdir(parents=True, exist_ok=True)
            retry = subprocess.run(
                [self.xsct,
                 str(self.tcl_dir / "build_app.tcl"),
                 str(hdf_path), str(src_dir), str(sdk_ws), str(point.tile_size)],
                capture_output=True, text=True, timeout=1800, shell=True
            )
            elf_path = sdk_ws / "tinyllm_app" / "Debug" / "tinyllm_app.elf"
            if not elf_path.exists():
                elf_path = sdk_ws / "tinyllm_app" / "Release" / "tinyllm_app.elf"
            if not elf_path.exists():
                log_path = output_dir / "sdk_retry_error.log"
                with open(log_path, 'w') as f:
                    f.write(retry.stdout + "\n" + retry.stderr)
                print(f"    [BOARD] ELF toujours introuvable après retry")
                return {"status": "NO_ELF"}

        hw_platform_dir = sdk_ws / "hw_platform"

        # --- 2. Démarrer capture UART ---
        uart_lines = []
        uart_done = threading.Event()

        def uart_reader():
            try:
                ser = serial.Serial(self.com_port, 115200, timeout=1)
                # Drop stale bytes from a previous run so capture starts clean.
                try:
                    ser.reset_input_buffer()
                except Exception:
                    pass
                start = time.time()
                while time.time() - start < 1200:  # 20 min timeout (TinyStories tiled GEMM)
                    raw = ser.readline()
                    if raw:
                        line = raw.decode('utf-8', errors='replace').strip()
                        uart_lines.append(line)
                        if "DSE_CSV_END" in line:
                            uart_done.set()
                            break
                ser.close()
            except Exception as e:
                uart_lines.append(f"UART_ERROR: {e}")

        uart_thread = threading.Thread(target=uart_reader, daemon=True)
        uart_thread.start()

        # --- 3. Programmer et exécuter via XSDB ---
        print(f"    [BOARD] Programming {self.com_port}...")
        prog_result = subprocess.run(
            [self.xsdb,
             str(self.tcl_dir / "program_and_run.tcl"),
             str(bit_path), str(elf_path), str(hw_platform_dir)],
            capture_output=True, text=True, timeout=180, shell=True
        )
        program_failed = False
        if prog_result.returncode != 0:
            log_path = output_dir / "program_error.log"
            with open(log_path, 'w') as f:
                f.write(prog_result.stdout + "\n" + prog_result.stderr)
            print(f"    [BOARD] PROGRAM FAIL -> {log_path}")
            program_failed = True

        # --- 4. Attendre la fin de la capture UART ---
        uart_done.wait(timeout=1200)
        uart_thread.join(timeout=5)

        # Keep only the latest benchmark section to avoid stale prelude lines.
        banner = "TinyStories-15M Inference Benchmark"
        start_idx = None
        for i, line in enumerate(uart_lines):
            if banner in line:
                start_idx = i
        cleaned_lines = uart_lines[start_idx:] if start_idx is not None else uart_lines

        # Sauvegarder la sortie brute
        with open(output_dir / "uart_output.txt", 'w') as f:
            f.write("\n".join(cleaned_lines))

        print(f"    [BOARD] UART: {len(cleaned_lines)} lignes capturées")
        parsed = self._parse_uart_results(cleaned_lines)
        if program_failed and parsed.get("status") != "OK":
            parsed["status"] = "PROGRAM_FAIL"
        return parsed

    def _parse_uart_results(self, lines: list) -> dict:
        """Parse le CSV entre DSE_CSV_BEGIN et DSE_CSV_END."""
        result = {"status": "FAIL"}
        in_csv = False
        csv_lines = []

        for line in lines:
            if "UART_ERROR" in line:
                result["status"] = "UART_ERROR"
                return result
            if "DSE_CSV_BEGIN" in line:
                in_csv = True
                continue
            if "DSE_CSV_END" in line:
                in_csv = False
                result["status"] = "OK"
                continue
            if in_csv and line.strip():
                csv_lines.append(line.strip())

        if len(csv_lines) < 2:
            return result

        # Parse CSV: header + data rows
        header = csv_lines[0].split(",")
        total_cycles = 0
        total_us = 0.0
        errors = 0
        count = 0

        for row_str in csv_lines[1:]:
            cols = row_str.split(",")
            if len(cols) < len(header):
                continue
            row = dict(zip(header, cols))
            total_cycles += safe_int(row.get("inference_cycles", 0))
            total_us += safe_float(row.get("inference_us", 0))
            errors += safe_int(row.get("errors", 0))
            count += 1

        if count > 0:
            result["total_cycles"] = total_cycles // count
            result["total_us"] = total_us / count
            result["inference_us"] = total_us / count
            result["errors"] = errors
            # New TinyStories-15M fields
            last_row = dict(zip(header, csv_lines[-1].split(",")))
            result["matmul_calls"] = safe_int(last_row.get("matmul_calls", 0))
            # support both tokens_per_sec (old integer tokens/sec) and mtokens_per_sec (milli-tokens/sec)
            mtok = safe_int(last_row.get("mtokens_per_sec", 0))
            if mtok:
                result["tokens_per_sec"] = mtok / 1000.0
            else:
                result["tokens_per_sec"] = safe_int(last_row.get("tokens_per_sec", 0))

        return result

    def run_simulation(self, point: DesignPoint) -> dict:
        """Lance la simulation comportementale."""
        output_dir = self.results_dir / point.config_id / "sim"
        output_dir.mkdir(parents=True, exist_ok=True)

        csv_path = output_dir / "sim_results.csv"

        if self.dry_run:
            print(f"    [SIM] DRY RUN")
            return {"status": "DRY_RUN"}

        result = run_tcl(
            self.vivado,
            str(self.tcl_dir / "run_sim.tcl"),
            args=["10000", str(csv_path)],
            timeout=1800
        )

        if result.returncode != 0:
            return {"status": "FAIL"}

        # Parse les résultats de sim
        sim_data = {"status": "OK"}
        if csv_path.exists():
            with open(csv_path, 'r') as f:
                reader = csv.DictReader(f)
                max_latency = 0
                errors = 0
                for row in reader:
                    try:
                        t = float(row.get("txn_done_time_ns", 0))
                        if t > max_latency:
                            max_latency = t
                    except (ValueError, TypeError):
                        pass
                    try:
                        if row.get("error", "0") not in ("0", "N/A"):
                            errors += 1
                    except (ValueError, TypeError):
                        pass
                sim_data["max_txn_latency_ns"] = max_latency
                sim_data["errors"] = errors

        return sim_data

    def evaluate_point(self, point: DesignPoint) -> DesignMetrics:
        """Évalue complètement un point de design."""
        metrics = DesignMetrics(config_id=point.config_id)
        self._active_hls_ip_repo = None

        print(f"\n  --- Evaluating {point.config_id} ---")
        print(
            f"  NoC: topology={point.topology} num_matmul={point.num_matmul} num_mb={point.num_microblaze} "
            f"icache={point.mb_icache_kb}KB dcache={point.mb_dcache_kb}KB "
            f"fpu={point.mb_fpu} barrel={point.mb_barrel} "
            f"strategy={point.strategy} R_reg={point.r_register} W_reg={point.w_register} "
            f"WR_accept={point.write_acceptance} RD_accept={point.read_acceptance} "
            f"data_w={point.data_width} bram={point.bram_kb}KB clk={point.clock_period}ns"
        )
        print(
            f"  HLS: II={point.pipeline_ii} unroll={point.unroll_factor} "
                    f"part={point.partition_factor} clk={point.hls_clock_period}ns"
                )

        # 1. HLS (si mode le requiert)
        if self.mode in ("hls-only", "full", "synth", "board"):
            hls_data = self.run_hls_synthesis(point)
            if hls_data.get("status") == "FAIL":
                metrics.status = "HLS_FAIL"
                return metrics
            self._active_hls_ip_repo = hls_data.get("ip_repo")
            if (not self.dry_run and
                    self.mode in ("full", "synth", "board") and
                    not self._active_hls_ip_repo):
                metrics.status = "HLS_IP_FAIL"
                return metrics
            metrics.hls_latency_best = safe_int(hls_data.get("latency_best", 0))
            metrics.hls_latency_worst = safe_int(hls_data.get("latency_worst", 0))
            metrics.hls_lut = safe_int(hls_data.get("lut", 0))
            metrics.hls_ff = safe_int(hls_data.get("ff", 0))
            metrics.hls_bram = safe_int(hls_data.get("bram", 0))
            metrics.hls_dsp = safe_int(hls_data.get("dsp", 0))
            metrics.hls_estimated_clock = safe_float(hls_data.get("estimated_clock", 0))

        # 2. Configurer le NoC
        if self.mode in ("noc-only", "full", "synth", "board"):
            ok = self.configure_noc(point)
            if not ok:
                metrics.status = "NOC_CONFIG_FAIL"
                return metrics

        # 3. Synthèse Vivado (+ bitstream si mode board)
        if self.mode in ("noc-only", "full", "synth", "board"):
            gen_bit = (self.mode == "board")
            synth_data = self.run_vivado_synth(point, generate_bitstream=gen_bit)
            synth_status = synth_data.get("status", "OK")
            metrics.synth_wns = safe_float(synth_data.get("synth_wns", 0))
            metrics.synth_tns = safe_float(synth_data.get("synth_tns", 0))
            metrics.impl_wns = safe_float(synth_data.get("impl_wns", 0))
            metrics.impl_tns = safe_float(synth_data.get("impl_tns", 0))
            metrics.lut_used = safe_int(synth_data.get("lut_used", 0))
            metrics.lut_avail = safe_int(synth_data.get("lut_avail", 53200), default=53200)
            metrics.ff_used = safe_int(synth_data.get("ff_used", 0))
            metrics.ff_avail = safe_int(synth_data.get("ff_avail", 106400), default=106400)
            metrics.bram_used = safe_float(synth_data.get("bram_used", 0))
            metrics.bram_avail = safe_int(synth_data.get("bram_avail", 140), default=140)
            metrics.dsp_used = safe_int(synth_data.get("dsp_used", 0))
            metrics.dsp_avail = safe_int(synth_data.get("dsp_avail", 220), default=220)
            metrics.total_power_w = safe_float(synth_data.get("total_power_w", 0))
            metrics.dynamic_power_w = safe_float(synth_data.get("dynamic_power_w", 0))

            # Calculer Fmax
            if point.clock_period > 0:
                actual_period = point.clock_period - metrics.impl_wns
                if actual_period > 0:
                    metrics.fmax_mhz = 1000.0 / actual_period

            # Utilisation %
            if metrics.lut_avail > 0:
                metrics.lut_pct = 100.0 * metrics.lut_used / metrics.lut_avail
            if metrics.ff_avail > 0:
                metrics.ff_pct = 100.0 * metrics.ff_used / metrics.ff_avail
            if metrics.bram_avail > 0:
                metrics.bram_pct = 100.0 * metrics.bram_used / metrics.bram_avail
            if metrics.dsp_avail > 0:
                metrics.dsp_pct = 100.0 * metrics.dsp_used / metrics.dsp_avail

            if synth_status != "OK":
                metrics.status = str(synth_status)
                return metrics

        # 4. Simulation (optionnel, mode full uniquement)
        if self.mode == "full":
            sim_data = self.run_simulation(point)
            metrics.sim_max_txn_latency_ns = float(sim_data.get("max_txn_latency_ns", 0))
            metrics.sim_errors = int(sim_data.get("errors", 0))

        # 4b. Board execution (mode board)
        if self.mode == "board":
            board_data = self.run_on_board(point)
            metrics.board_status = board_data.get("status", "SKIP")
            if metrics.board_status != "OK":
                metrics.status = f"BOARD_{metrics.board_status}"
                return metrics
            metrics.board_total_cycles = safe_int(board_data.get("total_cycles", 0))
            metrics.board_total_us = safe_float(board_data.get("total_us", 0))
            metrics.board_inference_us = safe_float(board_data.get("inference_us", 0))
            metrics.board_errors = safe_int(board_data.get("errors", 0))

        # 5. Scoring
        metrics = self.score_metrics(point, metrics)
        if metrics.status == "PENDING":
            metrics.status = "OK"
        return metrics

    # -------------------------------------------------------------------------
    # Scoring et Pareto
    # -------------------------------------------------------------------------

    def score_metrics(self, point: DesignPoint, m: DesignMetrics) -> DesignMetrics:
        """Calcule les scores multi-objectifs."""

        # Score de performance (plus bas = mieux)
        # Combine latence HLS + slack timing + latence board
        perf_factors = []
        if m.hls_latency_worst > 0:
            perf_factors.append(m.hls_latency_worst / 323.0)  # normalisé vs baseline
        if m.impl_wns != 0:
            perf_factors.append(max(0, -m.impl_wns) / point.clock_period)  # violation %
        if m.fmax_mhz > 0:
            perf_factors.append(200.0 / m.fmax_mhz)  # normalisé vs 200MHz
        if m.board_inference_us > 0:
            perf_factors.append(m.board_inference_us / 1000.0)  # normalisé vs 1ms ref
        m.perf_score = sum(perf_factors) / max(len(perf_factors), 1)

        # Score d'area (plus bas = mieux)
        m.area_score = (
            0.4 * m.lut_pct / 100.0 +
            0.2 * m.ff_pct / 100.0 +
            0.2 * m.bram_pct / 100.0 +
            0.2 * m.dsp_pct / 100.0
        )

        # Score de puissance (plus bas = mieux)
        # Prend total_power_w en priorité, fallback sur dynamic_power_w.
        power_w = m.total_power_w if m.total_power_w > 0 else m.dynamic_power_w
        m.power_score = power_w if power_w > 0 else 1.0  # neutral penalty if unavailable

        # Score combiné (utilisé pour tri rapide/rapport)
        W_PERF = 0.5
        W_AREA = 0.3
        W_POWER = 0.2
        m.pareto_score = (
            W_PERF * m.perf_score +
            W_AREA * m.area_score +
            W_POWER * m.power_score
        )

        return m

    @staticmethod
    def _dominates(a: DesignMetrics, b: DesignMetrics) -> bool:
        """Retourne True si a domine b sur (perf, area, power), min=min."""
        return (
            a.perf_score <= b.perf_score and
            a.area_score <= b.area_score and
            a.power_score <= b.power_score and
            (
                a.perf_score < b.perf_score or
                a.area_score < b.area_score or
                a.power_score < b.power_score
            )
        )

    def _non_dominated_sort(self, metrics: List[DesignMetrics]) -> List[List[DesignMetrics]]:
        """Fast non-dominated sort (NSGA-II)."""
        if not metrics:
            return []

        dominates_map: Dict[str, List[str]] = {}
        domination_count: Dict[str, int] = {}
        by_id: Dict[str, DesignMetrics] = {m.config_id: m for m in metrics}
        fronts: List[List[DesignMetrics]] = [[]]

        for p in metrics:
            dominates_map[p.config_id] = []
            domination_count[p.config_id] = 0
            for q in metrics:
                if p is q:
                    continue
                if self._dominates(p, q):
                    dominates_map[p.config_id].append(q.config_id)
                elif self._dominates(q, p):
                    domination_count[p.config_id] += 1
            if domination_count[p.config_id] == 0:
                fronts[0].append(p)

        i = 0
        while i < len(fronts) and fronts[i]:
            next_front: List[DesignMetrics] = []
            for p in fronts[i]:
                for q_id in dominates_map[p.config_id]:
                    domination_count[q_id] -= 1
                    if domination_count[q_id] == 0:
                        next_front.append(by_id[q_id])
            if next_front:
                fronts.append(next_front)
            i += 1

        return fronts

    @staticmethod
    def _crowding_distance(front: List[DesignMetrics]) -> Dict[str, float]:
        """Calcule la crowding distance d'un front NSGA-II."""
        if not front:
            return {}
        if len(front) <= 2:
            return {m.config_id: float("inf") for m in front}

        dist: Dict[str, float] = {m.config_id: 0.0 for m in front}
        objectives = [
            lambda m: m.perf_score,
            lambda m: m.area_score,
            lambda m: m.power_score,
        ]

        for obj in objectives:
            sorted_front = sorted(front, key=obj)
            dist[sorted_front[0].config_id] = float("inf")
            dist[sorted_front[-1].config_id] = float("inf")
            vmin = obj(sorted_front[0])
            vmax = obj(sorted_front[-1])
            if vmax <= vmin:
                continue
            for i in range(1, len(sorted_front) - 1):
                prev_v = obj(sorted_front[i - 1])
                next_v = obj(sorted_front[i + 1])
                cid = sorted_front[i].config_id
                if dist[cid] != float("inf"):
                    dist[cid] += (next_v - prev_v) / (vmax - vmin)
        return dist

    def _select_nsga2_survivors(self, metrics: List[DesignMetrics], k: int) -> List[DesignMetrics]:
        """Sélectionne k survivants via rang Pareto + crowding distance."""
        if k <= 0:
            return []
        fronts = self._non_dominated_sort(metrics)
        survivors: List[DesignMetrics] = []
        for front in fronts:
            if len(survivors) + len(front) <= k:
                survivors.extend(front)
                continue
            dist = self._crowding_distance(front)
            ranked = sorted(front, key=lambda m: dist.get(m.config_id, 0.0), reverse=True)
            survivors.extend(ranked[:k - len(survivors)])
            break
        return survivors

    def find_pareto_front(self) -> List[DesignMetrics]:
        """Identifie le front de Pareto sur (perf_score, area_score, power_score)."""
        valid = [m for m in self.all_metrics if m.status == "OK"]
        fronts = self._non_dominated_sort(valid)
        return fronts[0] if fronts else []

    # -------------------------------------------------------------------------
    # Sauvegarde
    # -------------------------------------------------------------------------

    def save_results(self):
        """Sauvegarde tous les résultats en JSON et CSV."""
        # JSON complet
        json_path = self.results_dir / f"dse_{self.timestamp}.json"
        data = {
            "timestamp": self.timestamp,
            "mode": self.mode,
            "num_points": len(self.all_points),
            "points": [asdict(p) for p in self.all_points],
            "metrics": [asdict(m) for m in self.all_metrics],
        }
        with open(json_path, 'w') as f:
            json.dump(data, f, indent=2, default=str)

        # CSV résumé
        csv_path = self.results_dir / f"dse_{self.timestamp}.csv"
        if self.all_metrics:
            fieldnames = list(asdict(self.all_metrics[0]).keys())
            # Ajouter les paramètres du design point
            param_fields = list(asdict(self.all_points[0]).keys())
            all_fields = param_fields + [f for f in fieldnames if f not in param_fields]

            with open(csv_path, 'w', newline='') as f:
                writer = csv.DictWriter(f, fieldnames=all_fields)
                writer.writeheader()
                for point, metrics in zip(self.all_points, self.all_metrics):
                    row = {**asdict(point), **asdict(metrics)}
                    writer.writerow(row)

        print(f"\n  Résultats sauvés:")
        print(f"    JSON: {json_path}")
        print(f"    CSV:  {csv_path}")

    # -------------------------------------------------------------------------
    # Rapport final
    # -------------------------------------------------------------------------

    def print_summary(self):
        """Affiche le résumé du DSE."""
        print("\n" + "=" * 70)
        print("                    RÉSUMÉ DSE NoC 8x8")
        print("=" * 70)

        ok = [m for m in self.all_metrics if m.status == "OK"]
        fail = [m for m in self.all_metrics if m.status != "OK"]

        print(f"  Total configurations explorées: {len(self.all_metrics)}")
        print(f"  Succès:  {len(ok)}")
        print(f"  Échecs:  {len(fail)}")
        if fail:
            fail_reasons = {}
            for m in fail:
                fail_reasons[m.status] = fail_reasons.get(m.status, 0) + 1
            for reason, count in fail_reasons.items():
                print(f"    - {reason}: {count}")

        if not ok:
            print("\n  Aucune configuration valide trouvée.")
            return

        # Top 5 par score Pareto
        sorted_ok = sorted(ok, key=lambda m: m.pareto_score)
        print(f"\n  --- Top 5 configurations ---")
        print(f"  {'Rank':<5} {'Config':<15} {'Score':<8} {'Pwr(W)':<7} {'Fmax(MHz)':<10} "
              f"{'LUT%':<7} {'FF%':<7} {'BRAM%':<7} {'DSP%':<7} "
              f"{'HLS Lat':<9} {'WNS(ns)':<9}")
        print(f"  {'-'*5} {'-'*15} {'-'*8} {'-'*7} {'-'*10} "
              f"{'-'*7} {'-'*7} {'-'*7} {'-'*7} "
              f"{'-'*9} {'-'*9}")

        for i, m in enumerate(sorted_ok[:5]):
            # Trouver le point correspondant
            point = next((p for p in self.all_points if p.config_id == m.config_id), None)
            power_w = m.total_power_w if m.total_power_w > 0 else m.dynamic_power_w
            print(f"  {i+1:<5} {m.config_id:<15} {m.pareto_score:<8.4f} "
                  f"{power_w:<7.2f} "
                  f"{m.fmax_mhz:<10.1f} "
                  f"{m.lut_pct:<7.1f} {m.ff_pct:<7.1f} "
                  f"{m.bram_pct:<7.1f} {m.dsp_pct:<7.1f} "
                  f"{m.hls_latency_worst:<9} {m.impl_wns:<9.3f}")

        # Meilleur par objectif
        print(f"\n  --- Meilleur par objectif ---")
        best_fmax = max(ok, key=lambda m: m.fmax_mhz)
        best_area = min(ok, key=lambda m: m.area_score)
        best_perf = min(ok, key=lambda m: m.perf_score)
        best_power = min(ok, key=lambda m: m.power_score)

        print(f"  Meilleur Fmax:  {best_fmax.config_id} -> {best_fmax.fmax_mhz:.1f} MHz")
        print(f"  Plus petit:     {best_area.config_id} -> LUT={best_area.lut_pct:.1f}%")
        print(f"  Meilleur perf:  {best_perf.config_id} -> score={best_perf.perf_score:.4f}")
        print(f"  Plus basse pwr: {best_power.config_id} -> score={best_power.power_score:.4f}")

        # Front de Pareto
        pareto = self.find_pareto_front()
        print(f"\n  --- Front de Pareto ({len(pareto)} points) ---")
        for m in sorted(pareto, key=lambda x: x.perf_score):
            point = next((p for p in self.all_points if p.config_id == m.config_id), None)
            params = ""
            if point:
                params = (f"strat={point.strategy} R={point.r_register} "
                         f"WA={point.write_acceptance} RA={point.read_acceptance} "
                         f"II={point.pipeline_ii}")
            print(f"    {m.config_id}: perf={m.perf_score:.4f} "
                  f"area={m.area_score:.4f} power={m.power_score:.4f} "
                  f"Fmax={m.fmax_mhz:.1f}MHz "
                  f"[{params}]")

    # -------------------------------------------------------------------------
    # Run principal
    # -------------------------------------------------------------------------

    @staticmethod
    def _point_key(point: DesignPoint, field_names: List[str]) -> Tuple:
        return tuple(getattr(point, name) for name in field_names)

    @staticmethod
    def _tournament_pick(candidates: List[str],
                         rank_map: Dict[str, int],
                         crowd_map: Dict[str, float],
                         rng: random.Random) -> str:
        if len(candidates) == 1:
            return candidates[0]
        a, b = rng.sample(candidates, 2)
        ra = rank_map.get(a, 10**9)
        rb = rank_map.get(b, 10**9)
        if ra < rb:
            return a
        if rb < ra:
            return b
        ca = crowd_map.get(a, 0.0)
        cb = crowd_map.get(b, 0.0)
        if ca > cb:
            return a
        if cb > ca:
            return b
        return a if rng.random() < 0.5 else b

    def _breed_child(self,
                     p1: DesignPoint,
                     p2: DesignPoint,
                     field_names: List[str],
                     field_values: Dict[str, List],
                     key_to_point: Dict[Tuple, DesignPoint],
                     remaining_ids: set,
                     rng: random.Random) -> Optional[DesignPoint]:
        """Crossover + mutation vers un point valide non encore évalué."""
        k1 = self._point_key(p1, field_names)
        k2 = self._point_key(p2, field_names)

        for _ in range(30):
            genes = []
            use_crossover = rng.random() < self.nsga_crossover_rate
            for i, fname in enumerate(field_names):
                base = k1[i]
                if use_crossover and rng.random() < 0.5:
                    base = k2[i]
                # Keep population in no-MicroBlaze region when both parents are MB0.
                if fname == "num_microblaze" and p1.num_microblaze == 0 and p2.num_microblaze == 0:
                    base = 0
                    genes.append(base)
                    continue
                if rng.random() < self.nsga_mutation_rate:
                    vals = field_values[fname]
                    if vals:
                        base = rng.choice(vals)
                genes.append(base)
            cand = key_to_point.get(tuple(genes))
            if cand and cand.config_id in remaining_ids:
                return cand

        for fallback in (p1, p2):
            if fallback.config_id in remaining_ids:
                return fallback
        return None

    def _evaluate_and_record(self,
                             point: DesignPoint,
                             idx: int,
                             total: int,
                             start_time: float) -> DesignMetrics:
        elapsed = time.time() - start_time
        if idx > 0:
            eta = (elapsed / idx) * (total - idx)
            eta_str = f"ETA: {eta/60:.0f}min"
        else:
            eta_str = ""

        print(f"\n[{idx+1}/{total}] {point.config_id} {eta_str}")
        metrics = self.evaluate_point(point)
        self.all_points.append(point)
        self.all_metrics.append(metrics)
        self.save_results()
        print(f"  -> status={metrics.status} score={metrics.pareto_score:.4f} "
              f"Fmax={metrics.fmax_mhz:.1f}MHz LUT={metrics.lut_pct:.1f}%")
        return metrics

    def _run_grid(self, candidates: List[DesignPoint], budget: int):
        points = list(candidates[:budget])
        print(f"\n  Points de design à explorer: {len(points)}")
        print(f"  Résultats dans: {self.results_dir}")
        start_time = time.time()
        for i, point in enumerate(points):
            self._evaluate_and_record(point, i, len(points), start_time)

    def _run_nsga2(self, candidates: List[DesignPoint], budget: int):
        print(f"\n  Points candidats: {len(candidates)}")
        print(f"  Budget d'évaluation: {budget}")
        print(f"  Search: NSGA-II (pop={self.nsga_population}, mut={self.nsga_mutation_rate}, "
              f"cross={self.nsga_crossover_rate}, seed={self.nsga_seed})")
        print(f"  Résultats dans: {self.results_dir}")

        rng = random.Random(self.nsga_seed)
        by_id: Dict[str, DesignPoint] = {p.config_id: p for p in candidates}
        remaining_ids = set(by_id.keys())
        field_names = [f.name for f in fields(DesignPoint) if f.name != "config_id"]
        field_values = {
            name: sorted({getattr(p, name) for p in candidates})
            for name in field_names
        }
        key_to_point = {
            self._point_key(p, field_names): p
            for p in candidates
        }

        pop_size = min(self.nsga_population, budget, len(candidates))
        if pop_size <= 0:
            return

        evaluated_by_id: Dict[str, DesignMetrics] = {}
        eval_idx = 0
        start_time = time.time()

        # Prefer no-MicroBlaze points at initialization so NSGA-II starts from
        # the region the project currently targets in practice.
        mb0_ids = [cid for cid in remaining_ids if by_id[cid].num_microblaze == 0]
        init_ids: List[str] = []
        if mb0_ids:
            take_mb0 = min(pop_size, len(mb0_ids))
            init_ids.extend(rng.sample(mb0_ids, take_mb0))
        if len(init_ids) < pop_size:
            rest_pool = [cid for cid in remaining_ids if cid not in set(init_ids)]
            init_ids.extend(rng.sample(rest_pool, pop_size - len(init_ids)))
        init_mb0 = sum(1 for cid in init_ids if by_id[cid].num_microblaze == 0)
        print(f"  NSGA-II init bias: num_microblaze=0 -> {init_mb0}/{len(init_ids)} points")
        for cid in init_ids:
            m = self._evaluate_and_record(by_id[cid], eval_idx, budget, start_time)
            evaluated_by_id[cid] = m
            remaining_ids.remove(cid)
            eval_idx += 1
            if eval_idx >= budget:
                return

        population_ids = [cid for cid in init_ids if cid in evaluated_by_id]

        while eval_idx < budget and remaining_ids:
            pop_metrics = [evaluated_by_id[cid] for cid in population_ids if cid in evaluated_by_id]
            if not pop_metrics:
                pop_metrics = list(evaluated_by_id.values())

            fronts = self._non_dominated_sort(pop_metrics)
            rank_map: Dict[str, int] = {}
            crowd_map: Dict[str, float] = {}
            for rank, front in enumerate(fronts):
                dist = self._crowding_distance(front)
                for m in front:
                    rank_map[m.config_id] = rank
                    crowd_map[m.config_id] = dist.get(m.config_id, 0.0)

            parent_ids = [m.config_id for m in pop_metrics]
            if len(parent_ids) < 2:
                parent_ids = list(evaluated_by_id.keys())

            offspring: List[DesignPoint] = []
            attempts = 0
            while (len(offspring) < pop_size and
                   eval_idx + len(offspring) < budget and
                   remaining_ids and
                   attempts < pop_size * 40):
                p1_id = self._tournament_pick(parent_ids, rank_map, crowd_map, rng)
                p2_id = self._tournament_pick(parent_ids, rank_map, crowd_map, rng)
                child = self._breed_child(
                    by_id[p1_id], by_id[p2_id],
                    field_names, field_values, key_to_point,
                    remaining_ids, rng
                )
                attempts += 1
                if not child:
                    continue
                if child.config_id in remaining_ids and all(c.config_id != child.config_id for c in offspring):
                    offspring.append(child)

            if not offspring:
                need = min(pop_size, budget - eval_idx, len(remaining_ids))
                rem_mb0 = [cid for cid in remaining_ids if by_id[cid].num_microblaze == 0]
                pick: List[str] = []
                if rem_mb0:
                    take_mb0 = min(need, len(rem_mb0))
                    pick.extend(rng.sample(rem_mb0, take_mb0))
                if len(pick) < need:
                    rem_other = [cid for cid in remaining_ids if cid not in set(pick)]
                    pick.extend(rng.sample(rem_other, need - len(pick)))
                for cid in pick:
                    offspring.append(by_id[cid])

            new_ids = []
            for child in offspring:
                m = self._evaluate_and_record(child, eval_idx, budget, start_time)
                evaluated_by_id[child.config_id] = m
                remaining_ids.remove(child.config_id)
                new_ids.append(child.config_id)
                eval_idx += 1
                if eval_idx >= budget:
                    break

            combined_ids = list(dict.fromkeys(population_ids + new_ids))
            combined_metrics = [evaluated_by_id[cid] for cid in combined_ids if cid in evaluated_by_id]
            keep = min(pop_size, len(combined_metrics))
            population_ids = [m.config_id for m in self._select_nsga2_survivors(combined_metrics, keep)]

    def run(self):
        """Lance le DSE complet."""
        print("=" * 70)
        print(f"  NoC 8x8 — Design Space Exploration")
        print(f"  Mode:      {self.mode}")
        print(f"  Démarré:   {self.timestamp}")
        print(f"  Base dir:  {self.base_dir}")
        print(f"  Vivado:    {self.vivado}")
        print(f"  Vitis HLS: {self.vitis_hls}")
        print(f"  Search:    {self.search}")
        if self.mode == "board":
            print(f"  XSCT:      {self.xsct}")
            print(f"  XSDB:      {self.xsdb}")
            print(f"  COM Port:  {self.com_port}")
        print("=" * 70)

        # Générer tous les candidats
        candidates = self.generate_design_points()
        if not candidates:
            print("\n  Aucun point de design généré.")
            return

        budget = len(candidates)
        if self.max_points:
            budget = min(budget, self.max_points)
            if len(candidates) > budget:
                print(f"\n  Limitation à {budget} évaluations "
                      f"(sur {len(candidates)} candidats)")

        # Reset des résultats (ordre = ordre d'évaluation)
        self.all_points = []
        self.all_metrics = []

        start_time = time.time()
        if self.search == "nsga2":
            self._run_nsga2(candidates, budget)
        else:
            self._run_grid(candidates, budget)

        total_time = time.time() - start_time
        print(f"\n  Temps total: {total_time/60:.1f} minutes")

        self.print_summary()
        self.save_results()


# =============================================================================
# CLI
# =============================================================================

def main():
    parser = argparse.ArgumentParser(
        description="DSE NoC 8x8 + MatMul HLS",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Modes:
  hls-only    Explore uniquement les paramètres HLS (rapide, ~minutes)
  noc-only    Explore uniquement les paramètres du crossbar NoC
  synth       HLS + configure NoC + synthèse Vivado (pas de sim)
  full        NoC + HLS + synthèse + simulation (le plus complet)
  board       HLS + synth + bitstream + programme ZedBoard + mesure inference

Exemples:
  python dse_noc.py --mode hls-only --vitis-hls "C:/Xilinx/Vivado/2019.1/bin/vivado_hls.bat"
  python dse_noc.py --mode noc-only --vivado "C:/Xilinx/Vivado/2019.1/bin/vivado.bat" --max 20
  python dse_noc.py --mode full --vivado ... --vitis-hls ... --max 10
  python dse_noc.py --mode board --com-port COM4 --max 5
  python dse_noc.py --mode noc-only --dry-run  # Voir les configs sans exécuter
"""
    )
    parser.add_argument("--vivado",
                        default=r"C:\Xilinx\Vivado\2019.1\bin\vivado.bat",
                        help="Chemin vers vivado.bat")
    parser.add_argument("--vitis-hls",
                        default=r"C:\Xilinx\Vivado\2019.1\bin\vivado_hls.bat",
                        help="Chemin vers vivado_hls.bat (v2019.1)")
    parser.add_argument("--mode",
                        choices=["hls-only", "noc-only", "synth", "full", "board"],
                        default="noc-only",
                        help="Mode d'exploration (default: noc-only)")
    parser.add_argument("--max", dest="max_points", type=int,
                        help="Nombre max de design points à explorer")
    parser.add_argument("--search", choices=["grid", "nsga2"], default="nsga2",
                        help="Stratégie d'exploration (default: nsga2)")
    parser.add_argument("--population", type=int, default=8,
                        help="Taille de population NSGA-II (default: 8)")
    parser.add_argument("--mutation-rate", type=float, default=0.2,
                        help="Taux de mutation NSGA-II (default: 0.2)")
    parser.add_argument("--crossover-rate", type=float, default=0.9,
                        help="Taux de crossover NSGA-II (default: 0.9)")
    parser.add_argument("--seed", type=int, default=42,
                        help="Seed aléatoire NSGA-II (default: 42)")
    parser.add_argument("--com-port", default="COM4",
                        help="Port COM UART du ZedBoard (default: COM4)")
    parser.add_argument("--xsdk",
                        default=r"C:\Xilinx\SDK\2019.1\bin\xsdk.bat",
                        help="Chemin vers xsdk.bat")
    parser.add_argument("--dry-run", action="store_true",
                        help="Afficher les configs sans exécuter")

    args = parser.parse_args()

    dse = NocDSE(args)
    dse.run()


if __name__ == "__main__":
    main()
