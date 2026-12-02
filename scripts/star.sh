#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --output=slurm-star-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run a STAR mapping job for paired-end reads after creating a genome index
# Useage: sbatch scripts/star.sh <genome index dir> <FASTQ file read 1> <FASTQ file read 2> <output dir>

# STAR container (with gzip container)
STAR_CONTAINER=oras://community.wave.seqera.io/library/star_gzip:451d0678f7838024

# Copy the placeholder variables
index="$1"
fastq_r1="$2"
fastq_r2="$3"
outdir="$4"
sample=$(basename -s _1_val_1.fq.gz "$fastq_r1")

# Create the output directory if necessary
mkdir -p "$outdir"

# Initial logging
echo "Starting script star.sh"
date
echo "Input genome index: $index"
echo "Input read 1: $fastq_r1"
echo "Input read 2: $fastq_r2"
echo

# Run STAR mapping
# The STAR command line uses the following format: STAR --option1 option1values --option2 option2values ...
apptainer exec "$STAR_CONTAINER" STAR --runThreadN 8 --runMode alignReads --genomeDir "$index" --readFilesIn "$fastq_r1" "$fastq_r2" --readFilesCommand zcat --quantMode TranscriptomeSAM --outFileNamePrefix "$outdir"/"$sample"

# Finall logging
echo
echo "Successfully finished script star.sh"
date