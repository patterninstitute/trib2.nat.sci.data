#!/usr/bin/bash

# Start screen to keep job safe
screen -S rnaseq

# Move to the folder where the pipeline will be run
cd /pearl/projects/trib2_bibiwolf/rnaseq_workflow

# Activate the conda enviroment where Nextflow and nf-core are installed
conda activate env_nf

# Run the rnaseq nf-core pipeline
nextflow run nf-core/rnaseq \
    --input samplesheet.csv \
    --outdir results \
    --gtf genomes/gencode.v41.primary_assembly.annotation.gtf.gz \
    --fasta genomes/GRCh38.primary_assembly.genome.fa.gz \
    -profile docker

# Clean up after successful pipeline completion 
# (the code in brackets allows cleaning the nextflow cache for all runs not just the last one) 
nextflow clean $(nextflow log -q) -f

