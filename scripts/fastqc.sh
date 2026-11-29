#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --output=slurm-fastqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run FastQC on each paired-end read
# Useage: sbatch scripts/fastqc.sh fastqc --outdir <outdir> <FASTQ file>

# FastQC container
FASTQC_CONTAINER=oras://community.wave.seqera.io/library/fastqc:0.13.0--918df8ee88833f73

# Copy placeholder variables
fastq="$1"
outdir="$2"

# Initial logging
echo "Starting script fastqc.sh"
date
echo "Input FASTQ file: $fastq"
echo "Output directory: $outdir"

# Create the output directory if needed
mkdir -p "$outdir"

# Run FastQC with its container
apptainer exec "$FASTQC_CONTAINER" fastqc --outdir "$outdir" "$fastq"

# Final logging
echo
echo "Successfully finished script fastqc.sh"
date