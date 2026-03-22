"""
Plot a simple bar chart comparing CPU-only and NoC throughput in mTokens/s.

Usage:
  python dse/plot_mtokens_compare.py
  python dse/plot_mtokens_compare.py --cpu 1167 --noc 1930
"""

import argparse
from pathlib import Path

try:
    import matplotlib.pyplot as plt
except ImportError:
    raise SystemExit("pip install matplotlib")


DEFAULT_CPU_MTOKENS = 1167
DEFAULT_NOC_MTOKENS = 1930


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Plot CPU-only vs NoC throughput in mTokens/s."
    )
    parser.add_argument(
        "--cpu",
        type=float,
        default=DEFAULT_CPU_MTOKENS,
        help=f"CPU-only throughput in mTokens/s (default: {DEFAULT_CPU_MTOKENS})",
    )
    parser.add_argument(
        "--noc",
        type=float,
        default=DEFAULT_NOC_MTOKENS,
        help=f"NoC throughput in mTokens/s (default: {DEFAULT_NOC_MTOKENS})",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=Path(__file__).parent / "results" / "plots" / "mtokens_compare.png",
        help="Output PNG path.",
    )
    return parser


def plot_comparison(cpu_mtokens: float, noc_mtokens: float, output_path: Path) -> None:
    output_path.parent.mkdir(parents=True, exist_ok=True)

    labels = ["CPU-only", "NoC"]
    values = [cpu_mtokens, noc_mtokens]
    colors = ["#6c757d", "#1f77b4"]
    speedup = noc_mtokens / cpu_mtokens if cpu_mtokens else 0.0

    fig, ax = plt.subplots(figsize=(7, 5))
    bars = ax.bar(labels, values, color=colors, width=0.6)

    ax.set_title("Throughput Comparison: CPU-only vs NoC")
    ax.set_ylabel("mTokens/s")
    ax.set_axisbelow(True)
    ax.grid(axis="y", alpha=0.3)
    ax.set_ylim(0, max(values) * 1.25 if values else 1.0)

    for bar, value in zip(bars, values):
        ax.text(
            bar.get_x() + bar.get_width() / 2.0,
            bar.get_height() + max(values) * 0.03,
            f"{value:.0f}",
            ha="center",
            va="bottom",
            fontsize=11,
            fontweight="bold",
        )

    ax.text(
        0.5,
        max(values) * 1.12,
        f"NoC speedup: {speedup:.2f}x",
        ha="center",
        va="center",
        fontsize=11,
        bbox={"boxstyle": "round,pad=0.3", "facecolor": "#f2f2f2", "edgecolor": "#cccccc"},
    )

    plt.tight_layout()
    plt.savefig(output_path, dpi=200)
    plt.close(fig)

    print(f"Saved: {output_path}")
    print(f"CPU-only: {cpu_mtokens:.0f} mTokens/s")
    print(f"NoC:      {noc_mtokens:.0f} mTokens/s")
    print(f"Speedup:  {speedup:.2f}x")


def main() -> None:
    parser = build_parser()
    args = parser.parse_args()
    plot_comparison(args.cpu, args.noc, args.output)


if __name__ == "__main__":
    main()
