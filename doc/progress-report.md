# Progress report: 11/29/26

## Steps that have already been completed/in-progress

### FASTQ files downloaded from NCBI SRA

#### First attempt at writing loop to automate SRA download
Based on feedback from the proposal, I have written a for loop in `protocol.md` that utilizes `sra_download.sh`. The aim is to loop over the entire list of accession numbers rather than invidually downloading each sample's data. The first loop I wrote was: 

```bash
for accession in data/sra_accession_numbers.txt); do bash scripts/sra_download.sh "$accession" results/fastq_reads; done
```

I then recieved the following error message upon executing that loop:

```
Starting script sra_download.sh
Sun Nov 29 11:23:55 AM EST 2026
Run accession: data/sra_accession_numbers.txt
Output directory: results/fastq_reads

INFO:    Downloading oras image
215.7MiB / 215.7MiB [========================================================] 100 % 58.1 MiB/s 0s
INFO:    Digest: sha256:509d50378b89ad23aa12fe6f0f5db37d3f4a395c73f093c9e85d28b8eef91396
INFO:    gocryptfs not found, will not be able to use gocryptfs
2026-11-29T16:24:01 prefetch.3.4.1: 1) Resolving 'data/sra_accession_numbers.txt'...
'data/sra_accession_numbers.txt' is a local non-kart file
INFO:    Using cached SIF image
INFO:    Digest: sha256:509d50378b89ad23aa12fe6f0f5db37d3f4a395c73f093c9e85d28b8eef91396
INFO:    gocryptfs not found, will not be able to use gocryptfs
2026-11-29T16:24:04 fasterq-dump.3.4.1 err: the input data is missing the QUALITY-column
fasterq-dump quit with error code 3
```

I think it is passing the actual line/file of `data/sra_accession_numbers.txt` as the first argument rather than the actual accession number desired. 

#### Troubleshooting the loop for automating SRA download

I changed the loop to address the issue above and I also realized that I was running this with `bash` rather than `sbatch` so I changed that as well: 

```bash
for accession in $(cat data/sra_accession_numbers.txt); do sbatch scripts/sra_download.sh "$accession" results/fastq_reads; done
```

My understanding is that $(cat) turns the accession numbers in the .txt file into variables that can be used. Before executing this updated loop, I decided to check that it will be calling the right accession numbers that I actually want using using `echo`: 

```bash
for accession in $(cat data/sra_accession_numbers.txt); do echo sbatch scripts/sra_download.sh "$accession" results/fastq_reads; done
```

The output (below) confirms the correct number and IDs of the samples I want to download:

```
sbatch scripts/sra_download.sh SRR2048580 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048581 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048582 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048583 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048584 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048585 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048586 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048587 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048588 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048589 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048590 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048591 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048592 results/fastq_reads
sbatch scripts/sra_download.sh SRR2048593 results/fastq_reads
```

I then also realized that I want the reads to be downloaded into `data` rather than `results` so I changed that as well before executing the batch job:

```bash
for accession in $(cat data/sra_accession_numbers.txt); do sbatch scripts/sra_download.sh "$accession" data/fastq_reads; done
```

#### Running updated loop that automates download of SRA

I believe all batch jobs finished successfully because I there were 14 slurm logs (matching the number of samples) and I did not recieve any emails indicating errors/fail. I moved the slurm logs to `data/fastq_reads/logs`.

*Question: What do I do with the .sra files that appear after download for each accession? Should they just go into a subdirectory in data? For now, I have them in .gitignore*

### The reference genome was downloaded

I followed the same steps as in GA5 to download the *Bos taurus* reference genome. It was placed into `data/ref`.

### Scripts for FastQC and TrimGalore were prepared and executed 

I began writing the scripts for FastQC and TrimGalore to run on my selected samples based on the previous examples and assignments. These were executed using loops as written in `protocol.md`.
I had an initial issue with my FastQC loop (was running on the `data/fastq_reads` directory instead of each read) but I fixed it. I am getting better at trying to use `echo` to check that the command is using the right samples/files. After this fix, the batch jobs all ran successfully (no fail emails and checked for "Successfully finished" messages). Similarly, the TrimGalore ran fine.

## To-do list

I recieved good feedback on the project outline/workflow so I have been working through that as written in the proposal. The following items remain to be completed:

1. Write and execute scripts for STAR and Salmon; the MultiQC script and associated command has been prepared but is awaiting the results of the remaining processes to be executed. 

2. Import Salmon output into R for DEseq2; I anticipate this will take additional time to complete as this is also something we did not necessarily do in class.

3. Complete data visualization with ggplot2.

Due to the holiday this week, I wasn't able to spend as much time on this. It took me a while to figure out how to download the data as we had not necessarily done it before in class. Running FastQC and TrimGalore went pretty smoothly. 