# LINC03112-42 Primate Dual-Gate Translational Brake & PAR1 Dosage Reproducibility Package

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python 3.10+](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/)
[![Reproducible Seed](https://img.shields.io/badge/PRNG_Seed-20261219-green.svg)](#reproducibility)

This repository provides the complete, self-contained, computationally lightweight bioinformatics, biophysical, and stochastic-kinetic validation pipeline accompanying the research article characterizing the **primate-specific dual-gate translational brake (`uORF73` + 5'-leader G-quadruplex + 182-nt NMD geometry)** over the 450-Myr-conserved transmembrane microprotein **`LINC03112-42`** in the human pseudoautosomal region **PAR1 (`Xp22.33 / Yp11.32`)**.

> **Note:** In accordance with double-blind and peer-review submission standards, this archive intentionally excludes the manuscript directory and contains strictly the reproducibility code, cached public-database snapshots, analytical tables, and figure-generation scripts.

## Repository Structure

```text
.
├── README.md                   # Documentation and reproduction instructions
├── LICENSE                     # MIT License
├── CITATION.cff                # Citation metadata for GitHub and Zenodo
├── environment.yml             # Conda environment specification
├── requirements.txt            # Pip dependencies
├── Makefile                    # One-command end-to-end reproduction
├── scripts/
│   ├── run_analysis.py         # Live public-API retrieval, statistics, and kinetic MC validation
│   └── generate_figures.py     # Publication-grade 300 DPI PNG and vector PDF figures
├── data/                       # Cached JSON snapshots retrieved from public APIs (2026-12-19)
└── results/
    ├── analysis_summary.json   # Complete machine-readable statistical & modeling output
    └── figures/                # Generated Figures 1–4 (PNG and PDF)
```

## Public Data Sources

All primary biological records are retrieved programmatically from open public repositories (with local JSON caching in `data/` for deterministic offline execution):

1. **Ensembl REST API (GRCh38.p14)**: `LINC03112` (`ENSG00000289007`, chrX; `ENSG00000292360`, chrY), alternative brain exon 1 (`chrX:2,584,026–2,584,154`, minus strand), flanking introns, terminal exon (`chrX:2,566,022–2,567,292`), and vertebrate orthologs (`ENSDART00000187194`, `ENSXETT00000098201`).
2. **UCSC Genome Browser API (`hg38`)**: 100-vertebrate `phastCons100way` and `phyloP100way` conservation tracks, ENCODE `encodeCcreCombined`, and `cpgIslandExt` (`CpG: 147`, `chrX:2,583,412–2,584,744`).
3. **MyVariant.info / gnomAD (`hg38`)**: Human population SNVs across `chrX:2,584,026–2,584,154`, annotated simultaneously in Frame 0 (`LINC03112-42`) and Frame +2 (`uORF73`).
4. **UniProtKB REST API**: Canonical human SERCA-regulating transmembrane microproteins (`P0DN84` DWORF, `P26678` PLN, `O00631` SLN, `P0DMT0` MLN, `P0DI80` ELN/SMIM6, `Q8WVX3` ALN/C4orf3, `A0A1B0GTB2` pTUNAR).
5. **GTEx Portal API v2 (`gtex_v8`)**: Median tissue TPM across human cortex, hypothalamus, and non-brain tissues for PAR1 neighbors (`DHRSX`, `ZBED1`, `ASMT`, `CD99`), `ATP2A2` (SERCA2), neuronal RBPs (`FMR1`, `CPEB4`, `RBFOX1`, `SRRM4`, `PTBP1`), and ASD-PPI core nodes (`DCAF7`, `DYRK1A`, `FOXP1`).

## Reproducibility

All stochastic procedures (10,000 amino-acid composition shuffles, 2,000 Altschul–Erickson dinucleotide-preserving permutations per transcript domain, and 10,000 Monte Carlo prior-predictive and PRCC global sensitivity draws) use the fixed deterministic NumPy `Generator` seed **`20261219`**.

### Quick Start

```bash
# 1. Create environment (pip or conda)
pip install -r requirements.txt
# or: conda env create -f environment.yml && conda activate linc03112-par1

# 2. Run the full analysis and regenerate all figures
make all
# or:
python3 scripts/run_analysis.py
python3 scripts/generate_figures.py
```

Running against the cached `data/` directory completes in under 15 seconds on a standard laptop CPU. To force fresh retrieval from live APIs, remove `data/*.json` before executing `scripts/run_analysis.py`.

## Version Tag

`v1.0.0` (2026-12-19)

## License

Released under the [MIT License](LICENSE).
