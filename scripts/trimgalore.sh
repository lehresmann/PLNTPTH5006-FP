#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-trimgalore-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run TrimGalore on the paired end FASTQ files of one sample
# Useage: sbatch scripts/trimgalore.sh <R1 FASTQ file> <R2 FASTQ file> <output dir>

# TrimGalore container
TRIMGALORE_CONTAINER=oras://community.wave.seqera.io/library/trim-galore:2.6.0--0e9c0efe356600f7

# Copy the placeholder variables
fastq_r1="$1"
fastq_r2="$2"
outdir="$3"

# Initial logging
echo "Starting script trimgalore.sh"
date
echo "Input R1 FASTQ file: $fastq_r1"
echo "Input R2 FASTQ file: $fastq_r2"
echo "Output directory: $outdir"
echo

# Create output directory if needed
mkdir -p "$outdir"

# Run TrimGalore with its container
apptainer exec "$TRIMGALORE_CONTAINER" trim_galore --paired --fastqc --output_dir "$outdir" "$fastq_r1" "$fastq_r2" 

# Final logging
echo
echo "Successfully finished script trimgalore.sh"
date