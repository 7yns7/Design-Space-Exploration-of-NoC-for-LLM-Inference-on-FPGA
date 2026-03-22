"""
Visualisation des résultats DSE NoC 8x8
========================================

Lit les résultats JSON/CSV du DSE et génère des graphiques:
  - Front de Pareto 3D (perf vs area vs power)
  - Heatmaps des paramètres
  - Impact de chaque paramètre sur Fmax et utilisation
  - Comparaison des stratégies crossbar

Usage:
  pip install matplotlib numpy pandas
  python plot_results.py results/dse_YYYYMMDD_HHMMSS.json
"""

import argparse
import json
import os
import sys
from pathlib import Path

try:
    import matplotlib.pyplot as plt
    import matplotlib.cm as cm
    from mpl_toolkits.mplot3d import Axes3D  # noqa: F401 (register 3D projection)
    import numpy as np
except ImportError:
    print("pip install matplotlib numpy")
    sys.exit(1)

try:
    import pandas as pd
    HAS_PANDAS = True
except ImportError:
    HAS_PANDAS = False
    print("WARN: pandas non installé, fonctionnalités réduites")


def _load_one_results(json_path: Path) -> dict:
    """Charge un seul fichier JSON de résultats DSE."""
    with open(json_path, 'r') as f:
        return json.load(f)


def _is_full_config_id(config_id: str) -> bool:
    """Retourne True si l'ID correspond à une config full_*."""
    if not config_id:
        return False
    base = config_id.split("::", 1)[-1]
    return base.startswith("full_")


def _filter_full_only(data: dict) -> dict:
    """Conserve uniquement les points/metrics de type full_*."""
    points = data.get("points", [])
    metrics = data.get("metrics", [])

    full_points = [p for p in points if _is_full_config_id(p.get("config_id", ""))]
    full_metrics = [m for m in metrics if _is_full_config_id(m.get("config_id", ""))]

    out = dict(data)
    out["points"] = full_points
    out["metrics"] = full_metrics
    out["num_points"] = len(full_points)
    out["filtered_non_full_points"] = len(points) - len(full_points)
    out["filtered_non_full_metrics"] = len(metrics) - len(full_metrics)
    return out


def load_results(json_files: list[Path]) -> dict:
    """Charge et agrège un ou plusieurs fichiers JSON de résultats DSE."""
    if not json_files:
        raise ValueError("Aucun fichier JSON fourni")

    if len(json_files) == 1:
        return _filter_full_only(_load_one_results(json_files[0]))

    merged = {
        "timestamp": "MULTI_RUN_AGGREGATE",
        "mode": "multi",
        "points": [],
        "metrics": [],
        "source_files": [str(p) for p in json_files],
    }

    for json_path in json_files:
        data = _load_one_results(json_path)
        run_tag = data.get("timestamp") or json_path.stem.replace("dse_", "")

        for p in data.get("points", []):
            cfg = p.get("config_id", "unknown")
            p2 = dict(p)
            p2["source_run"] = run_tag
            p2["orig_config_id"] = cfg
            p2["config_id"] = f"{run_tag}::{cfg}"
            merged["points"].append(p2)

        for m in data.get("metrics", []):
            cfg = m.get("config_id", "unknown")
            m2 = dict(m)
            m2["source_run"] = run_tag
            m2["orig_config_id"] = cfg
            m2["config_id"] = f"{run_tag}::{cfg}"
            merged["metrics"].append(m2)

    return _filter_full_only(merged)


def plot_pareto(data: dict, output_dir: Path):
    """Trace le front de Pareto 3D: performance vs area vs power."""
    metrics = data["metrics"]
    ok = [m for m in metrics if m["status"] == "OK"]
    if not ok:
        print("Pas de données valides pour Pareto")
        return

    perf = [m["perf_score"] for m in ok]
    area = [m["area_score"] for m in ok]
    power = [
        m.get("power_score",
              m.get("total_power_w", m.get("dynamic_power_w", 1.0)))
        for m in ok
    ]
    fmax = [m["fmax_mhz"] for m in ok]
    labels = [m["config_id"] for m in ok]

    # Trouver le Pareto front
    pareto_mask = []
    for i, m in enumerate(ok):
        dominated = False
        for j, other in enumerate(ok):
            if i == j:
                continue
            other_power = other.get("power_score",
                                    other.get("total_power_w", other.get("dynamic_power_w", 1.0)))
            this_power = m.get("power_score",
                               m.get("total_power_w", m.get("dynamic_power_w", 1.0)))
            if (other["perf_score"] <= m["perf_score"] and
                other["area_score"] <= m["area_score"] and
                other_power <= this_power and
                (other["perf_score"] < m["perf_score"] or
                 other["area_score"] < m["area_score"] or
                 other_power < this_power)):
                dominated = True
                break
        pareto_mask.append(not dominated)

    fig = plt.figure(figsize=(12, 8))
    ax = fig.add_subplot(111, projection='3d')

    # Points normaux
    scatter = ax.scatter(
        [p for i, p in enumerate(perf) if not pareto_mask[i]],
        [a for i, a in enumerate(area) if not pareto_mask[i]],
        [pw for i, pw in enumerate(power) if not pareto_mask[i]],
        c=[f for i, f in enumerate(fmax) if not pareto_mask[i]],
        cmap='viridis', alpha=0.5, s=60, edgecolors='gray',
        label='Dominé'
    )

    # Points Pareto
    pareto_perf = [p for i, p in enumerate(perf) if pareto_mask[i]]
    pareto_area = [a for i, a in enumerate(area) if pareto_mask[i]]
    pareto_power = [pw for i, pw in enumerate(power) if pareto_mask[i]]
    pareto_fmax = [f for i, f in enumerate(fmax) if pareto_mask[i]]
    pareto_labels = [l for i, l in enumerate(labels) if pareto_mask[i]]

    ax.scatter(pareto_perf, pareto_area, pareto_power,
               c=pareto_fmax, cmap='viridis',
               s=150, edgecolors='red', linewidths=2,
               zorder=5, label='Front de Pareto')

    # Tracer une trajectoire indicative sur le front
    sorted_pareto = sorted(zip(pareto_perf, pareto_area, pareto_power), key=lambda x: x[0])
    if sorted_pareto:
        ax.plot([p[0] for p in sorted_pareto],
                [p[1] for p in sorted_pareto],
                [p[2] for p in sorted_pareto],
                'r--', alpha=0.5, linewidth=1)

    # Labels des points Pareto
    for i, (px, py, pz, lbl) in enumerate(zip(pareto_perf, pareto_area, pareto_power, pareto_labels)):
        ax.text(px, py, pz, lbl, fontsize=7)

    cbar = plt.colorbar(scatter, ax=ax)
    cbar.set_label('Fmax (MHz)')
    ax.set_xlabel('Score Performance (bas = mieux)')
    ax.set_ylabel('Score Area (bas = mieux)')
    ax.set_zlabel('Score Power (bas = mieux)')
    ax.set_title('DSE NoC 8x8 — Front de Pareto 3D')
    ax.legend()
    ax.view_init(elev=22, azim=35)

    plt.tight_layout()
    plt.savefig(output_dir / "pareto_front_3d.png", dpi=150)
    plt.close()
    print(f"  Sauvé: {output_dir / 'pareto_front_3d.png'}")


def plot_param_impact(data: dict, output_dir: Path):
    """Trace l'impact de chaque paramètre sur Fmax et LUT%."""
    points = data["points"]
    metrics = data["metrics"]

    # Merger points et metrics par config_id
    merged = {}
    for p in points:
        merged[p["config_id"]] = {"point": p}
    for m in metrics:
        if m["config_id"] in merged and m["status"] == "OK":
            merged[m["config_id"]]["metrics"] = m

    valid = {k: v for k, v in merged.items()
             if "metrics" in v and v["metrics"]["status"] == "OK"}

    if not valid:
        print("Pas de données pour impact paramètres")
        return

    # Paramètres à analyser
    noc_params = ["strategy", "r_register", "w_register",
                  "write_acceptance", "read_acceptance",
                  "data_width", "clock_period"]
    hls_params = ["pipeline_ii", "unroll_factor", "partition_factor"]

    all_params = noc_params + hls_params
    existing_params = [p for p in all_params
                       if p in list(valid.values())[0]["point"]]

    if not existing_params:
        return

    num_params = len(existing_params)
    fig, axes = plt.subplots(2, num_params, figsize=(4*num_params, 8))
    if num_params == 1:
        axes = axes.reshape(2, 1)

    for col, param in enumerate(existing_params):
        # Grouper par valeur de paramètre
        groups = {}
        for v in valid.values():
            val = v["point"].get(param)
            if val is not None:
                if val not in groups:
                    groups[val] = {"fmax": [], "lut": []}
                groups[val]["fmax"].append(v["metrics"]["fmax_mhz"])
                groups[val]["lut"].append(v["metrics"]["lut_pct"])

        if not groups:
            continue

        keys = sorted(groups.keys())

        # Fmax boxplot
        ax1 = axes[0][col]
        fmax_data = [groups[k]["fmax"] for k in keys]
        bp1 = ax1.boxplot(fmax_data, labels=[str(k) for k in keys])
        ax1.set_title(f'{param}')
        ax1.set_ylabel('Fmax (MHz)' if col == 0 else '')
        ax1.grid(True, alpha=0.3)

        # LUT% boxplot
        ax2 = axes[1][col]
        lut_data = [groups[k]["lut"] for k in keys]
        bp2 = ax2.boxplot(lut_data, labels=[str(k) for k in keys])
        ax2.set_ylabel('LUT %' if col == 0 else '')
        ax2.grid(True, alpha=0.3)

    fig.suptitle('Impact des paramètres sur Fmax et utilisation LUT', fontsize=14)
    plt.tight_layout()
    plt.savefig(output_dir / "param_impact.png", dpi=150)
    plt.close()
    print(f"  Sauvé: {output_dir / 'param_impact.png'}")


def plot_strategy_comparison(data: dict, output_dir: Path):
    """Compare les stratégies crossbar (SHARED vs CROSSBAR)."""
    points = data["points"]
    metrics = data["metrics"]

    merged = {}
    for p in points:
        merged[p["config_id"]] = p
    for m in metrics:
        if m["config_id"] in merged and m["status"] == "OK":
            merged[m["config_id"]].update(m)

    valid = [v for v in merged.values() if "fmax_mhz" in v]

    if not valid or "strategy" not in valid[0]:
        return

    shared = [v for v in valid if v.get("strategy") == 0]
    crossbar = [v for v in valid if v.get("strategy") == 2]

    if not shared or not crossbar:
        return

    fig, axes = plt.subplots(1, 3, figsize=(15, 5))

    # Fmax
    axes[0].hist([v["fmax_mhz"] for v in shared], alpha=0.5, label="SHARED", bins=10)
    axes[0].hist([v["fmax_mhz"] for v in crossbar], alpha=0.5, label="CROSSBAR", bins=10)
    axes[0].set_xlabel("Fmax (MHz)")
    axes[0].set_ylabel("Count")
    axes[0].legend()
    axes[0].set_title("Distribution Fmax")

    # LUT
    axes[1].hist([v["lut_pct"] for v in shared], alpha=0.5, label="SHARED", bins=10)
    axes[1].hist([v["lut_pct"] for v in crossbar], alpha=0.5, label="CROSSBAR", bins=10)
    axes[1].set_xlabel("LUT %")
    axes[1].legend()
    axes[1].set_title("Distribution LUT")

    # Scatter Fmax vs LUT
    axes[2].scatter([v["lut_pct"] for v in shared],
                    [v["fmax_mhz"] for v in shared],
                    alpha=0.6, label="SHARED", marker='o')
    axes[2].scatter([v["lut_pct"] for v in crossbar],
                    [v["fmax_mhz"] for v in crossbar],
                    alpha=0.6, label="CROSSBAR", marker='^')
    axes[2].set_xlabel("LUT %")
    axes[2].set_ylabel("Fmax (MHz)")
    axes[2].legend()
    axes[2].set_title("Fmax vs LUT")
    axes[2].grid(True, alpha=0.3)

    fig.suptitle("SHARED vs CROSSBAR Strategy", fontsize=14)
    plt.tight_layout()
    plt.savefig(output_dir / "strategy_comparison.png", dpi=150)
    plt.close()
    print(f"  Sauvé: {output_dir / 'strategy_comparison.png'}")


def plot_hls_tradeoffs(data: dict, output_dir: Path):
    """Trace les trade-offs HLS: latence vs resources."""
    metrics = data["metrics"]
    ok = [m for m in metrics if m["status"] == "OK" and m.get("hls_latency_worst", 0) > 0]

    if not ok:
        return

    fig, axes = plt.subplots(1, 3, figsize=(15, 5))

    lat = [m["hls_latency_worst"] for m in ok]
    lut = [m["hls_lut"] for m in ok]
    dsp = [m["hls_dsp"] for m in ok]
    bram = [m["hls_bram"] for m in ok]

    # Latence vs LUT
    axes[0].scatter(lut, lat, c=dsp, cmap='plasma', alpha=0.7, s=80)
    axes[0].set_xlabel("HLS LUT")
    axes[0].set_ylabel("Latence (cycles)")
    axes[0].set_title("Latence vs LUT")
    axes[0].grid(True, alpha=0.3)

    # Latence vs DSP
    axes[1].scatter(dsp, lat, c=lut, cmap='plasma', alpha=0.7, s=80)
    axes[1].set_xlabel("HLS DSP")
    axes[1].set_ylabel("Latence (cycles)")
    axes[1].set_title("Latence vs DSP")
    axes[1].grid(True, alpha=0.3)

    # BRAM vs Latence
    axes[2].scatter(bram, lat, c=dsp, cmap='plasma', alpha=0.7, s=80)
    axes[2].set_xlabel("HLS BRAM")
    axes[2].set_ylabel("Latence (cycles)")
    axes[2].set_title("Latence vs BRAM")
    axes[2].grid(True, alpha=0.3)

    fig.suptitle("HLS MatMul Trade-offs", fontsize=14)
    plt.tight_layout()
    plt.savefig(output_dir / "hls_tradeoffs.png", dpi=150)
    plt.close()
    print(f"  Sauvé: {output_dir / 'hls_tradeoffs.png'}")


def plot_status_distribution(data: dict, output_dir: Path):
    """Trace la distribution des statuts des points DSE."""
    metrics = data["metrics"]
    if not metrics:
        print("Pas de données pour la distribution des statuts")
        return

    status_counts = {}
    for m in metrics:
        status = m.get("status", "UNKNOWN")
        status_counts[status] = status_counts.get(status, 0) + 1

    if not status_counts:
        print("Pas de statuts à tracer")
        return

    ordered_items = []
    if "OK" in status_counts:
        ordered_items.append(("OK", status_counts.pop("OK")))
    ordered_items.extend(sorted(status_counts.items(), key=lambda item: (-item[1], item[0])))

    labels = [item[0] for item in ordered_items]
    counts = [item[1] for item in ordered_items]
    total = sum(counts)

    colors = []
    for label in labels:
        if label == "OK":
            colors.append("#2ca02c")
        elif "FAIL" in label or "OVERFLOW" in label or "OVERUTIL" in label:
            colors.append("#d62728")
        elif "DRY_RUN" in label:
            colors.append("#7f7f7f")
        else:
            colors.append("#1f77b4")

    fig, ax = plt.subplots(figsize=(12, 6))
    bars = ax.bar(labels, counts, color=colors, edgecolor="black", linewidth=0.5)

    ax.set_title("Status Distribution Across Evaluated DSE Points")
    ax.set_ylabel("Count")
    ax.set_xlabel("Status")
    ax.set_axisbelow(True)
    ax.grid(axis="y", alpha=0.3)
    plt.setp(ax.get_xticklabels(), rotation=35, ha="right")

    y_offset = max(counts) * 0.02 if counts else 0.5
    for bar, count in zip(bars, counts):
        pct = 100.0 * count / total if total else 0.0
        ax.text(
            bar.get_x() + bar.get_width() / 2.0,
            bar.get_height() + y_offset,
            f"{count}\n({pct:.1f}%)",
            ha="center",
            va="bottom",
            fontsize=9,
        )

    plt.tight_layout()
    plt.savefig(output_dir / "status_distribution.png", dpi=150)
    plt.close()
    print(f"  Sauvé: {output_dir / 'status_distribution.png'}")


def generate_report(data: dict, output_dir: Path):
    """Génère un rapport texte complet."""
    report_path = output_dir / "dse_report.txt"

    metrics = data["metrics"]
    ok = [m for m in metrics if m["status"] == "OK"]

    with open(report_path, 'w') as f:
        f.write("=" * 70 + "\n")
        f.write("        RAPPORT DSE — NoC 8x8 + MatMul HLS\n")
        f.write(f"        Timestamp: {data['timestamp']}\n")
        f.write(f"        Mode: {data['mode']}\n")
        if data.get("source_files"):
            f.write(f"        Sources: {len(data['source_files'])} runs\n")
        f.write("=" * 70 + "\n\n")

        f.write(f"Total design points: {len(metrics)}\n")
        f.write(f"Succès: {len(ok)}\n")
        f.write(f"Échecs: {len(metrics) - len(ok)}\n\n")
        if data.get("filtered_non_full_points", 0) > 0 or data.get("filtered_non_full_metrics", 0) > 0:
            f.write(
                "Filtre full_* appliqué: "
                f"{data.get('filtered_non_full_points', 0)} points et "
                f"{data.get('filtered_non_full_metrics', 0)} metrics exclus\n\n"
            )

        if ok:
            best = min(ok, key=lambda m: m["pareto_score"])
            f.write("--- MEILLEURE CONFIGURATION ---\n")
            f.write(f"Config ID: {best['config_id']}\n")
            f.write(f"Score Pareto: {best['pareto_score']:.4f}\n")
            f.write(f"Fmax: {best['fmax_mhz']:.1f} MHz\n")
            f.write(f"LUT: {best['lut_pct']:.1f}%\n")
            f.write(f"FF:  {best['ff_pct']:.1f}%\n")
            f.write(f"BRAM: {best['bram_pct']:.1f}%\n")
            f.write(f"DSP: {best['dsp_pct']:.1f}%\n")
            f.write(f"WNS (impl): {best['impl_wns']:.3f} ns\n")
            if best.get('hls_latency_worst', 0) > 0:
                f.write(f"HLS Latency: {best['hls_latency_worst']} cycles\n")
            f.write("\n")

            # Point correspondant
            point = next((p for p in data["points"]
                         if p["config_id"] == best["config_id"]), None)
            if point:
                f.write("Paramètres:\n")
                for k, v in point.items():
                    if k != "config_id":
                        f.write(f"  {k}: {v}\n")

        f.write("\n--- TOUTES LES CONFIGURATIONS ---\n")
        f.write(f"{'ID':<15} {'Status':<12} {'Score':<8} {'Fmax':<8} "
                f"{'LUT%':<7} {'WNS':<8}\n")
        f.write("-" * 65 + "\n")
        for m in sorted(metrics, key=lambda x: x.get("pareto_score", 999)):
            f.write(f"{m['config_id']:<15} {m['status']:<12} "
                    f"{m.get('pareto_score', 999):<8.4f} "
                    f"{m.get('fmax_mhz', 0):<8.1f} "
                    f"{m.get('lut_pct', 0):<7.1f} "
                    f"{m.get('impl_wns', 0):<8.3f}\n")

    print(f"  Rapport: {report_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Génère les graphiques DSE à partir d'un ou plusieurs JSON."
    )
    parser.add_argument(
        "input",
        nargs="?",
        default=None,
        help="Fichier JSON ou dossier contenant dse_*.json (défaut: dse/results).",
    )
    parser.add_argument(
        "--latest",
        action="store_true",
        help="Utiliser uniquement le dernier dse_*.json.",
    )
    args = parser.parse_args()

    default_results_dir = Path(__file__).parent / "results"
    target = Path(args.input) if args.input else default_results_dir

    if target.is_dir():
        discovered = sorted(target.glob("dse_*.json"))
    else:
        discovered = [target]

    if not discovered:
        print("Aucun fichier dse_*.json trouvé.")
        print("Usage: python plot_results.py [results.json|results_dir] [--latest]")
        sys.exit(1)

    if args.latest:
        selected = [discovered[-1]]
        print(f"Utilisation du dernier résultat: {selected[0]}")
    else:
        selected = discovered
        if len(selected) > 1:
            print(f"Agrégation de {len(selected)} runs DSE")
        else:
            print(f"Utilisation du résultat: {selected[0]}")

    data = load_results(selected)
    output_dir = selected[0].parent / "plots"
    output_dir.mkdir(exist_ok=True)

    print(f"Génération des graphiques DSE...")
    if len(selected) == 1:
        print(f"  Source: {selected[0]}")
    else:
        print(f"  Sources: {len(selected)} fichiers JSON")
    print(f"  Output: {output_dir}")
    if data.get("filtered_non_full_points", 0) > 0 or data.get("filtered_non_full_metrics", 0) > 0:
        print(
            "  Filtre full_*: "
            f"-{data.get('filtered_non_full_points', 0)} points, "
            f"-{data.get('filtered_non_full_metrics', 0)} metrics"
        )
    print(f"  Points analysés (full_*): {len(data.get('points', []))}")

    plot_pareto(data, output_dir)
    plot_status_distribution(data, output_dir)
    plot_param_impact(data, output_dir)
    plot_strategy_comparison(data, output_dir)
    plot_hls_tradeoffs(data, output_dir)
    generate_report(data, output_dir)

    print("\nTerminé!")


if __name__ == "__main__":
    main()
