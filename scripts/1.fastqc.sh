#!/usr/bin/env bash
#SBATCH --cpus-per-task=2
#SBATCH --mem-per-cpu=1000M
#SBATCH --time=02:0:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=fastqc_analysis
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error 
'''
Goal: checking the quality of the reads using  fastqc version 0.12.1.
'''

#====1.Creation of the directories
mkdir -p logs/out logs/err
#====2.We define variables containing the input and output paths 
READS_DIR="/data/courses/rnaseq_course/toxoplasma_de/reads_Lung" #input with the samples files
OUT_DIR="/data/users/skatouche/rnaseq_project_skatouche/data/raw_data/QC_output" # output directory for fastqc results
#===3. FastQC is run within the apptainer container
apptainer exec --bind /data /containers/apptainer/fastqc-0.12.1.sif fastqc --threads $SLURM_CPUS_PER_TASK --outdir "$OUT_DIR" "$READS_DIR"/*.fastq.gz
