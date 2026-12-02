# Stickleback RNA-seq analysis (HW2)

The project analyzes the Stickleback class dataset. 

## Data

| File | Description | Source |
|---|---|---|
| `Stickle_RNAseq.tsv` | RNA-seq counts, 80 fish × 600 genes | [Course website](https://wcresko.github.io/BioE_Comp_Tools_Fa2026/Data_Folder/Stickle_RNAseq.tsv) |

The data are not tracked in this repository. Download the file and place it in `data/`.

## Repository structure

```
.
├── data/                          # raw data (not tracked)
├── scripts/analyze_stickleback.R  # analysis script
├── results/                       # tables and figures from the script
├── report.qmd                     # Quarto report
├── environment.yml                # conda environment
└── README.md
```

## Environment

```bash
conda env create -f environment.yml
conda activate [environment name]
```

## Reproducing the results

From the project root:

```bash
Rscript scripts/analyze_stickleback.R
quarto render report.qmd
```