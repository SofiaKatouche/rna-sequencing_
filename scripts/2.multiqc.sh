#!/usr/bin/env bash
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=1000M
#SBATCH --time=00:20:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=multiqc_analysis
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error 

#Goal: generating a repport by gathering the quality check of all the reads using MultiQC  multiQC version 1.11
module load MultiQC/1.11-foss-2021a

#====1.Creation of the directory
mkdir -p "/data/users/skatouche/rnaseq_project_skatouche/results/QC_output/multiqc_result"

#====2.We define variables containing the input and output paths 
FastQC_Result="/data/users/skatouche/rnaseq_project_skatouche/results/QC_output" #input directory
multiqc_result="/data/users/skatouche/rnaseq_project_skatouche/results/QC_output/multiqc_result" #output directory

#==== 3.executing the MultiQC module
multiqc "$FastQC_Result" --outdir "$multiqc_result"
