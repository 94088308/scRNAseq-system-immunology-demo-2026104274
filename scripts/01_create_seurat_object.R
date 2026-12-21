#!/usr/bin/env Rscript
# 01_create_seurat_object.R
# Purpose:
#   Load 10X Genomics scRNA-seq data and create a Seurat object.
#
# Input:
#   data/raw/filtered_feature_bc_matrix/
#
# Output:
#   results/objects/01_raw_seurat_object.rds
#
# Run from the repository root:
#   Rscript scripts/01_create_seurat_object.R

suppressPackageStartupMessages({
  library(Seurat)
  library(dplyr)
})

set.seed(123)

# Mitochondrial gene pattern:
# Human data usually use "^MT-"; mouse data usually use "^mt-".
mt_pattern <- "^MT-"

# 1. Set input and output paths
data_dir <- "data/raw/filtered_feature_bc_matrix"
output_dir <- "results/objects"
output_file <- file.path(output_dir, "01_raw_seurat_object.rds")

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

if (!dir.exists(data_dir)) {
  stop(
    "Input directory not found: ", data_dir,
    "\nPlace the 10X filtered_feature_bc_matrix files there before running ",
    "this script."
  )
}

# 2. Read 10X matrix
counts <- Read10X(data.dir = data_dir)

if (length(counts) == 0) {
  stop("No expression matrix was read from: ", data_dir)
}

# 3. Create Seurat object
seu <- CreateSeuratObject(
  counts = counts,
  project = "scRNAseq_system_immunology_demo",
  min.cells = 3,
  min.features = 200
)

# 4. Calculate mitochondrial gene percentage
seu[["percent.mt"]] <- PercentageFeatureSet(
  seu,
  pattern = mt_pattern
)

message(
  "Created Seurat object with ", ncol(seu), " cells and ",
  nrow(seu), " features."
)

# 5. Save raw Seurat object
saveRDS(seu, file = output_file)
message("Saved raw Seurat object to: ", output_file)
