#!/usr/bin/env Rscript
# Validate the repository structure and parse all R analysis scripts.
# This check does not download data or install Seurat.

required_files <- c(
  "README.md",
  ".gitignore",
  "scripts/01_create_seurat_object.R",
  "scripts/02_qc_cluster_marker.R",
  "docs/analysis_notes.md"
)

missing_files <- required_files[!file.exists(required_files)]
if (length(missing_files) > 0) {
  stop("Missing required file(s): ", paste(missing_files, collapse = ", "))
}

r_files <- list.files("scripts", pattern = "[.]R$", full.names = TRUE)
if (length(r_files) != 2) {
  stop("Expected exactly 2 R scripts in scripts/, found ", length(r_files))
}

for (r_file in r_files) {
  parse(r_file)
  cat("R syntax OK:", r_file, "\n")
}

cat("Repository validation passed.\n")
