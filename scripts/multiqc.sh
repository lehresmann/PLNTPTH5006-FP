#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --output=slurm-multiqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run MultiQC to generate summary report on the output of other programs in an input directory
# Useage: sbatch scripts/multiqc.sh <input dir> <output dir>

# MultiQC container
MULTIQC_CONTAINER=oras://community.wave.seqera.io/library/multiqc:1.35--562c547b518ebe20

# Copy placeholder variables
indir="$1"
outdir="$2"

# Initial logging
echo "Starting script multiqc.sh"
date
echo "Input directory: $indir"
echo "Output directory: $outdir"
echo

# Create output directory if needed
mkdir -p "$outdir"

# Run MultiQC
apptainer exec "$MULTIQC_CONTAINER" multiqc --outdir "$outdir" "$indir"

# Final logging
echo
echo "Successfully finished script multiqc.sh"
date