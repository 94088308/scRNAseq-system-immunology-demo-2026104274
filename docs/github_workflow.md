# GitHub workflow notes

This document records the Git and GitHub practices used in this project.

## 1. Branches

```text
main        stable, graded version of the project
revision_1  improvement round merged through a pull request
```

Typical commands:

```powershell
git switch main
git pull
git switch -c revision_1
# edit files
git status
git add .
git commit -m "Improve script reproducibility"
git push -u origin revision_1
```

After the pull request is reviewed and merged, the `revision_1` branch can be
deleted or kept as a record of the revision.

## 2. Commit messages

Use short, specific messages that describe the change:

```text
Initial commit for scRNA-seq analysis workflow
Add QC clustering and marker analysis script
Improve script reproducibility and input checks
Update README for revision 1
```

Avoid messages such as `update`, `test`, `111` or `final`.

## 3. Pull requests

A pull request is used to review changes before they enter `main`:

1. Push the topic branch.
2. Open a pull request against `main`.
3. Confirm the changed files and the automated syntax check.
4. Merge the pull request.
5. Pull the merged version into the local `main` branch.

## 4. Issues

Issues are used to track planned work, for example:

```text
Add integration workflow for multi-sample datasets
```

Reference an issue from a pull request with `Closes #1` so that it is closed
automatically after the merge.

## 5. Releases and tags

A release marks a reproducible snapshot of the code:

```powershell
git tag -a v1.0.0 -m "scRNA-seq workflow demo v1.0.0"
git push origin v1.0.0
```

On GitHub, the tag is then published as a release with a short description.
Release notes should list the scripts and analysis parameters included in that
version.

## 6. Automation

`.github/workflows/validate-r-syntax.yml` runs on pushes and pull requests. It
downloads R and runs `.github/scripts/validate_repo.R`, which checks required
files and parses each R script in `scripts/` to catch syntax errors before
merging. The workflow checks syntax only; it does not download the input data
or install Seurat.

## 7. Repository hygiene

Before every commit:

```powershell
git status
git diff --stat
git diff --cached
```

Never commit:

- `data/raw/`
- `results/objects/`
- `*.rds`, `*.h5`, `*.bam`, `*.fastq`, `*.gz`
- clinical or personal data

The repository stores code, documentation and small result files only.
