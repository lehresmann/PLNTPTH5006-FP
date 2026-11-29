#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=4
#SBATCH --time=1:00:00
#SBATCH --output=slurm-sra_download-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Download FASTQ files for sample from NCBI SRA
# Useage sbatch scripts/sra_download.sh <accession> <output dir>

# SRA tools container
SRATOOLS_CONTAINER=oras://community.wave.seqera.io/library/sra-tools:3.4.1--c9eb93771eedd04e

# Copy the placeholder variables
accession="$1"
outdir="$2"

# Initial logging
echo "Starting script sra_download.sh"
date
echo "Run accession: $accession"
echo "Output directory: $outdir"
echo

# Create output directory if needed
mkdir -p "$outdir"

# Step 1: download data from NCBI
apptainer exec "$SRATOOLS_CONTAINER" prefetch "$accession"

# Step 2: convert the data to FASTQ files (separate files for forward and reverse reads)
apptainer exec "$SRATOOLS_CONTAINER" fasterq-dump --split-files --threads 4 --outdir "$outdir" "$accession"

# Step 3: compress the FASTQ files
gzip "$outdir"/"$accession"*.fastq

# Final logging
echo
echo "Successfully finished script sra_download.sh"
date