#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --output=slurm-salmon-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Use Salmon to quantify transcripts with .sam files from STAR output
# Because STAR already performed mapping, a Salmon index is not necessary – use alignment-based mode for Salmon quantification

# Salmon container
SALMON_CONTAINER=oras://community.wave.seqera.io/library/salmon:2.12.0--380dc7a003260909

# Copy placeholder variables
transcripts="$1"
bam_file="$2"
outdir="$3"
sample_id=$(basename -s Aligned.toTranscriptome.out.bam "$bam_file")

# Create output directory if necessary
mkdir -p "$outdir"

# Initial logging
echo "Starting script salmon.sh"
date
echo "Reference transcriptome: $transcripts"
echo "Input file: $bam_file"
echo "Output directory: $outdir/$sample_id"
echo

# Run Salmon
apptainer exec "$SALMON_CONTAINER" salmon quant -t "$transcripts" -l A -a "$bam_file" -p 8 -o "$outdir"/"$sample_id"

# Final logging
echo
echo "Successfully finished script salmon.sh"
date