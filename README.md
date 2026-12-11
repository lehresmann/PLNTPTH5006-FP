# Final Project Description

## Overview

Fertility affects the capacity of an animal to concieve. For agricultural production animals, especially dairy cattle, poor fertility has a major economic impact for producers. The genetic basis (e.g. phenotype) for fertility remains poorly understood in mammals. 

The uterus is known to play a critical role in pregnancy establishment including being the site for fertilization, embryonic development, and the site of implantation. It is involved in paracrine and endocrine signaling between other maternal tissues and the embryo. After pregnancy establishment, the uterus contributes to the fetal-maternal interface (placenta). Thus, the uterus is a target tissue to investigate in relation to fertility. 

Publically available RNA sequencing data of uterine endometrial tissue from Holstein cows will be investigated to determine differentially expressed genes associated with high (Fert+) or low (Fert-) fertility. 

Data will be obtained from NCBI Sequence Read Archive (SRA) database. Specifically, samples are from BioProject PRJNA285675 sequenced using Illumina HiSeq 2500 platform (paired-end).

## Goals

The aim of the Final Project is to become more familiar with -omics computing skills and workflow, specifically RNA sequencing data, as my research lab intends to conduct studies that utilize RNA sequencing. To that end, samples that closely align with research done in our lab were selected for processing and analysis. 

## Workflow

1. Download data from NCBI SRA database

    - script: `sra_download.sh`
    
    - list of accession numbers for samples: `sra_accession_numbers.txt`
    
2. FastQC for raw read quality assessment

    - script: `fastqc.sh`

3. TrimGalore for quality and adapter read trimming

    - script: `trimgalore.sh`

4. Obtain the reference genome and transcript annotation for Bos taurus from NCBI

5. STAR read alignment to the reference genome

    - scripts: `star_index.sh` and `star.sh`

    - Uses `genomic.fna.gz` and `genomic.gtf.gz` files

6. Salmon for transcript-level quantification

    - script: `salmon.sh`

7. MultiQC to summarize the results of FastQC, TrimGalore, STAR, and Salmon

    - script: `multiqc.sh`

8. DESeq2 and ggplot2

    - scripts: `de-analysis.qmd` for steps on importing Salmon output and differential expression (DE) analysis in R

All raw data and scripts are located at the Ohio Supercomputer Center (OSC) in `/fs/ess/PAS3493/people/lehresmann/FP`.

## Future directions

Perform additional visualization of DEG, such as box plots, to better understand how these differ between Fert+ and Fert-.

Additionally, the scripts used herein primarily used the most basic options required to complete the task. I would like to spend more time understanding what more advanced options do to refine my pipeline. 

## Gen AI use

Gen AI was used to assist with creating the tx2gene dataframe to transform the Salmon output data to be useable for DESeq2 analysis. Specifically, it suggested to create my own tx2gene dataframe using the same assembly as was used for creating the STAR index as a pre-made option for Bos taurus from Bioconductor was likely outdated and none of the Salmon transcript IDs were mapping. Otherwise, my scripts and other components were based on course material or specific documentation available online. 