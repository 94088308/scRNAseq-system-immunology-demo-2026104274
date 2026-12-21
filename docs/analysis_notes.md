# Analysis notes

## Project

scRNAseq-system-immunology-demo-2026104274

## Author

陈选荣 (student ID: 2026104274)

## Research field

Medical omics and systems immunology

## Data type

Single-cell RNA-seq (10X Genomics, filtered feature-barcode matrix)

## Main software

- R
- Seurat
- dplyr
- ggplot2
- patchwork

## Input data

The input data should be stored locally in:

```text
data/raw/filtered_feature_bc_matrix/
```

The raw matrix is excluded from Git by `.gitignore`. Do not commit sequencing
data or large Seurat objects.

## Running order

From the repository root:

```bash
Rscript scripts/01_create_seurat_object.R
Rscript scripts/02_qc_cluster_marker.R
```

## QC parameters

```text
min.cells = 3
min.features = 200
nFeature_RNA > 200
nFeature_RNA < 6000
percent.mt < 15
```

The mitochondrial pattern is configured once at the top of
`scripts/01_create_seurat_object.R`:

```r
# Human data usually use "^MT-"; mouse data usually use "^mt-".
mt_pattern <- "^MT-"
```

It is then passed to `PercentageFeatureSet()`:

```r
seu[["percent.mt"]] <- PercentageFeatureSet(seu, pattern = mt_pattern)
```

## Dimensional reduction and clustering parameters

```text
Variable genes = 3000
PCA dimensions = 1:30
Resolution = 0.5
UMAP dimensions = 1:30
```

## Marker gene analysis

```text
only.pos = TRUE
min.pct = 0.25
logfc.threshold = 0.25
```

## Outputs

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

## Notes

These parameters should be adjusted according to species, tissue source,
sequencing depth and biological question.

For human data, mitochondrial genes usually start with `MT-`.

For mouse data, mitochondrial genes usually start with `mt-`.

A fixed random seed (`123`) is used in both scripts to make the demo more
reproducible. Script 02 writes the R session information to
`docs/session_info.txt` so package versions can be checked later.

## Version control notes

- `.gitignore` excludes large inputs and outputs.
- `main` contains the stable version.
- `revision_1` was used for an improvement round and merged by pull request.
