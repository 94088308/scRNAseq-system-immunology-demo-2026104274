# scRNAseq-system-immunology-demo-2026104274

## Project overview

This repository contains R scripts for a basic scRNA-seq analysis workflow using
Seurat. The project is designed for medical omics and systems immunology
research, especially for immune cell heterogeneity analysis, quality control,
clustering and marker gene visualization.

- **Author:** 陈选荣
- **Student ID:** 2026104274
- **GitHub:** [94088308](https://github.com/94088308)
- **Research field:** Medical omics and systems immunology

## Analysis workflow

This demo contains two R scripts:

1. `scripts/01_create_seurat_object.R`  
   Load 10X Genomics scRNA-seq data, create a Seurat object, calculate the
   mitochondrial gene percentage and save the raw Seurat object.

2. `scripts/02_qc_cluster_marker.R`  
   Perform quality control, normalization, dimensional reduction, clustering,
   UMAP visualization, marker gene analysis and immune marker visualization.

## Directory structure

```text
scRNAseq-system-immunology-demo-2026104274/
│
├── README.md
├── .gitignore
├── .github/
│   ├── scripts/
│   │   └── validate_repo.R
│   └── workflows/
│       └── validate-r-syntax.yml
├── scripts/
│   ├── 01_create_seurat_object.R
│   └── 02_qc_cluster_marker.R
├── data/
│   ├── raw/                  # local only; ignored by Git
│   └── metadata/
├── results/
│   ├── objects/              # local only; ignored by Git
│   └── tables/
├── figures/
│   └── figure1/
│
└── docs/
    ├── analysis_notes.md
    └── github_workflow.md
```

## Input data

The expected input data are 10X Genomics formatted files stored locally in:

```text
data/raw/filtered_feature_bc_matrix/
```

This folder usually contains:

```text
barcodes.tsv.gz
features.tsv.gz
matrix.mtx.gz
```

The input matrix is **not** included in this repository. Place the downloaded
10X files in the path above before running the scripts.

## Environment and dependencies

- R (tested with R 4.3 or newer)
- Seurat
- dplyr
- ggplot2
- patchwork

Install the required packages in R:

```r
install.packages(c("Seurat", "dplyr", "ggplot2", "patchwork"))
```

## Running order

Run both scripts from the repository root:

```bash
Rscript scripts/01_create_seurat_object.R
Rscript scripts/02_qc_cluster_marker.R
```

## Output files

Main output files include:

```text
results/objects/01_raw_seurat_object.rds
results/objects/02_processed_seurat_object.rds
results/tables/cluster_markers.csv
figures/figure1/QC_violin_before_filtering.pdf
figures/figure1/UMAP_clusters.pdf
figures/figure1/marker_dotplot.pdf
figures/figure1/featureplot_marker_genes.pdf
docs/session_info.txt
```

The output directories are created automatically by the scripts. The `.rds`
objects and the 10X input files are excluded by `.gitignore`; only code,
documentation and small result tables belong in this repository.

## Git and GitHub workflow

This repository follows a simple, reviewable workflow:

- `main` keeps the stable version.
- `revision_1` was used for an improvement round and merged through a pull
  request.
- Commits use short, descriptive messages.
- Releases use semantic version tags (for example `v1.0.0`).

See [docs/github_workflow.md](docs/github_workflow.md) for the detailed
branching, commit, pull request and release checklist.

## Revision 1 improvements

The `revision_1` branch was created to address issue #1 and was merged into
`main` through a pull request. It added:

- A configurable `mt_pattern` variable for human (`^MT-`) or mouse (`^mt-`)
  mitochondrial gene names.
- A fixed random seed in both scripts.
- Cell-count messages before and after quality-control filtering.
- Automatic saving of the R session information to
  `docs/session_info.txt`.
- Repository validation in GitHub Actions, including required-file checks and
  R syntax parsing.

## Notes

Large sequencing data and large Seurat objects are not uploaded to GitHub. This
repository is used to store code, documentation and small result files only.
