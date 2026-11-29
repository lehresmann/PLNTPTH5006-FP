# Protocol for FP

- Author: Lillian Ehresmann

- Date: 11/29/26

- This was run at the Ohio Supercomputer Center (OSC)

## Download project data from NCBI SRA

The list of SRA accession numbers associated with the sample reads for +Fert and -Fert Holstein endometrium tissue is provided in a .txt file. 

```bash
for accession in $(cat data/sra_accession_numbers.txt); do sbatch scripts/sra_download.sh "$accession" data/fastq_reads; done
```

## FastQC for raw read quality assessment

Assess the quality of the raw reads (FASTQ files) using FastQC. A summary report including tables and graphs of the data is the expected output. 

```bash
for fastq in data/fastq_reads/*.fastq.gz; do sbatch scripts/fastqc.sh "$fastq" results/fastqc; done
```

## TrimGalore for adapter and quality trimming of raw reads

TrimGalore performs adapter and quality trimming of reads. The additional option to run FastQC on the trimmed reads is also performed to obtain a report on the post-trimming quality. 

```bash
for fastq_r1 in data/fastq_reads/*_1.fastq.gz; do fastq_r2=${fastq_r1/_1/_2}; sbatch scripts/trimgalore.sh "$fastq_r1" "$fastq_r2" results/trimgalore; done
```

## STAR alignment of reads to the reference genome

Trimmed reads are aligned/mapped to the reference genome (Bos taurus).

```bash

```

### Obtain the reference genome for Bos taurus from NCBI

```bash
wget -P data/ref https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/002/263/795/GCF_002263795.3_ARS-UCD2.0/GCF_002263795.3_ARS-UCD2.0_genomic.fna.gz 
```

## Salmon for transcript abundance quantification

Use the output from STAR to generate transcript-level counts using Salmon.

```bash

```

## MultiQC to summarize the results of FastQC, TrimGalore, STAR, and Salmon

MultiQC compiles statistics for all samples across multiple bioinformatic tools into a single report. 

```bash
sbatch scripts/multiqc.sh results/ results/multiqc
```

## Positron &rarr; R 4.6.1

Downstream analyses, including differential gene expression, and data visualization is conducted in R using specialized packages.  

### DEseq2 for differential gene expression analysis

DEseq2 utilizes the Salmon output (transcript abundance) to determine genes that are differentially expressed. 

### ggplot2 for data visualization

ggplot2 is used to generate highly customizeable graphical representations of data.

#### Volcano plot for summarizing differentially expressed genes

#### Individual plots for DEG-of-interest