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

### Obtain the reference genome and transcript annotations for Bos taurus from NCBI

```bash
# Download the reference genome (FASTA)
wget -P data/ref https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/002/263/795/GCF_002263795.3_ARS-UCD2.0/GCF_002263795.3_ARS-UCD2.0_genomic.fna.gz 

# Download the transcript annotations (GTF)
wget -P data/ref https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/002/263/795/GCF_002263795.3_ARS-UCD2.0/GCF_002263795.3_ARS-UCD2.0_genomic.gtf.gz
```

## STAR alignment of reads to the reference genome

Trimmed reads are aligned/mapped to the reference genome (Bos taurus).

### Create STAR index

```bash
# Gunzip the input files, if necessary; STAR only accepts uncompressed files
gunzip --keep data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.fna.gz data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.gtf.gz

# Run star_index.sh script
sbatch scripts/star_index.sh results/star_index data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.fna data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.gtf

# Remove the unzipped input files, if necessary, to save storage
rm data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.fna data/ref/GCF_002263795.3_ARS-UCD2.0_genomic.gtf
```

### STAR mapping

```bash
for fastq_r1 in results/trimgalore/*_1_val_1.fq.gz; do fastq_r2=${fastq_r1/_1_val_1/_2_val_2}; sbatch scripts/star.sh results/star_index "$fastq_r1" "$fastq_r2" results/star; done
```

## Salmon for transcript abundance quantification

Use the output from STAR to generate transcript-level counts using Salmon. No Salmon indexing is required as alignment-based quantification mode is desired. 

```bash
# Download the reference transcriptome
wget -P data/ref https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/002/263/795/GCF_002263795.3_ARS-UCD2.0/GCF_002263795.3_ARS-UCD2.0_rna.fna.gz

# Run Salmon quantification
for bam in results/star/*Aligned.toTranscriptome.out.bam; do sbatch scripts/salmon.sh data/ref/GCF_002263795.3_ARS-UCD2.0_rna.fna.gz "$bam" results/salmon_quant; done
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

#### tximport

Used to transform transcript-level quantification (Salmon output) to gene-level (required for DESeq2). Involves creating a dataframe that maps transcript ID to gene ID (tx2gene).

### ggplot2 for data visualization

ggplot2 is used to generate highly customizeable graphical representations of data.

#### Volcano plot for summarizing differentially expressed genes

*Completed within the project timeframe.*

#### Individual plots for DEG-of-interest

*Was not completed within the project timeframe and is a future direction.*