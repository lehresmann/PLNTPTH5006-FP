# Project Overview

Publically available RNA sequencing data of uterine endometrial tissue from Holstein cows will be investigated to determine differentially expressed genes associated with genetically high (Fert+) or low (Fert-) fertility. 

# Data

I will work with publically available data from the NCBI SRA database. Specifically, BioProject PRJNA285675 which contains RNA sequencing data from the endometrium of Holstein cows (there is also corpus luteum data but I will only use the endometrium data). The data was published on 07/07/2015.

**SRA accession numbers**: 

1. SRR2048580 – Fert+

2. SRR2048581 – Fert+

3. SRR2048582 – Fert-

4. SRR2048583 – Fert+

5. SRR2048584 – Fert+

6. SRR2048585 – Fert-

7. SRR2048586 – Fert+

8. SRR2048587 – Fert-

9. SRR2048588 – Fert-

10. SRR2048589 – Fert+

11. SRR2048590 – Fert-

12. SRR2048591 – Fert+

13. SRR2048592 – Fert+

14. SRR2048593 – Fert-

**Instrument**: Illumina HiSeq 2000

**Sample Type**: paired-end

**Number of samples**: 14 total; 8 from Fert+ and 6 from Fert-

**Total size**: All 14 samples are 15.52 Gb

*Additional sample information: Fert+ and Fert- populations of cows were generated through several generations of selective breeding. As the name implies, Fert+ have high fertility due to genetics while Fert- have low fertility due to genetics. Approximately 56 days post-partum, cows underwent estrus synchronization and on day 13 of the estrous cycle, endometrial tissue biopsies were collected* 

# Proposed Project Workflow

My plan is to generate my own scripts to process these samples rather than use an nf-core pipeline. One thing I need to focus on is appropriate directory structure and file naming conventions. Version control (GitHub repository) will be used for the project and a `.gitignore` file will contain the relevant files. 

1. Download the select FASTQ files (14 samples) from NCBI SRA. This will be done as a Slurm batch job and the script will be designed such as the example provided in the "Finding and downloading data from NCBI" page of the course GitHub site. 

    - *Question: I see that the general usage of the sra_download.sh (which I will use as an example for my own script) is `sbatch scripts/sra_download.sh <run accession> <output dir>`, so I need to manually input each accession number? Is there a way to automate this with some kind of loop?*

2. FastQC for the raw reads to assess the quality of the data.  

3. TrimGalore for adapter and quality trimming of reads. 

4. STAR for alignment of reads to the reference genome. To obtain the reference genome for *Bos taurus*, it is the ARS-UCD2.0 assembly ([Reference genome](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_002263795.3/) &rarr; [FTP tab](https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/002/263/795/GCF_002263795.3_ARS-UCD2.0/) &rarr; select/copy link address for GCF_002263795.3_ARS-UCD2.0_genomic.fna.gz). Use `wget` to download the file.

    - *Question: In GA5, we did not use STAR prior to Salmon and it was explained that Salmon can be performed on its own (e.g. pseudo-alignment). Is it preferred or more common to perform alignment to the reference genome as opposed to the reference transcriptome in most RNA seq workflows?*

5. Salmon for transcript abundance quantification. Using the same options as to obtain the reference genome, the FASTA file with the annotated transcripts (GCF_002263795.3_ARS-UCD2.0_rna.fna.gz) will be downloaded. This is required to create the Salmon index. 

6. MultiQC to summarize the results of FastQC, TrimGalore, STAR, and Salmon. This allows for comparisons of different statistics and metrics across samples. 

7. Using R: DEseq2 for differential gene expression analysis for Fert+ compared to Fert-. This will use the quant.sf files that were outputs from Salmon. 

    - *Comment: at this point, I am not entirely sure how this will be performed as we have not covered much about R but it appears that there is relatively good documentation of using Salmon with DEseq2 ([Bioconductor tximport](https://bioconductor.org/packages/release/bioc/vignettes/tximport/inst/doc/tximport.html)). My understanding is that because Positron is connected to OSC, that is how I can use R and direct it to to the correct output files.*

8. Using R: ggplot2 for data visualization. For differential gene expression analyses, a volcano plot is popular to show all the genes that are significantly up- and downregulated. I also like the idea of creating a heatmap to summarize the top up- and downregulated genes in each group. Also, if there are specific genes-of-interest that are differentially expressed, I could make a box plot. 

    - *Comment: I think these portions in R will take me longer as we have not spent as much class time on this yet. I feel relatively comfortable with the data processing steps from all the practice examples in class.*

# Project Goal

I have chosen this data to work with because it is similar to data we generated in our lab in the past. We recently collaborated with a bioinformatician to help with processing bulk RNA sequencing data and differential gene expression analysis. He provided a brief overview of the methods but I am interested in working through a similar workflow as he used so I can better understand and explain how the data was processed and analyzed. To that end, my proposed workflow as written above is based more on this course's material, but I am wondering if I am able to test other tools. For example, it is my understanding that our collaborator used FastQC &rarr; TrimGalore &rarr; Hisat2 &rarr; htseq-count &rarr; edgeR. 