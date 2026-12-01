#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=60
#SBATCH --output=slurm-star_index-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Create a STAR index for a genome FASTA file
# Useage: sbatch scripts/star_index.sh <output dir> <input FASTA file> <input GTF file>

# STAR container
STAR_CONTAINER=oras://community.wave.seqera.io/library/star:2.7.11b--d61915af03bd3432

# Copy the placeholder variables
outdir="$1"
fasta="$2"
gtf="$3"

# Initial logging
echo "Starting script star_index.sh"
date
echo "Input genome FASTA file: $fasta"
echo "Input genome GTF file: $gtf"
echo "Output directory: $outdir"
echo

# Create the output directory if needed
mkdir -p "$outdir"

# Run STAR
# The STAR command line uses the following format: STAR --option1 option1values --option2 option2values ...
apptainer exec "$STAR_CONTAINER" STAR --runThreadN 8 --runMode genomeGenerate --genomeDir "$outdir" --genomeFastaFiles "$fasta" --sjdbGTFfile "$gtf" --sjdbOverhang 100

# Final logging
echo
echo "Successfully finished script star_index.sh"
date