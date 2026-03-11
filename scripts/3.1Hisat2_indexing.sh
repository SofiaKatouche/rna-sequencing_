#!/usr/bin/env bash
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=8000M
#SBATCH --time=03:00:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=indexing
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error 

#Goal: creating the index files of the genome 
#Tool: Hisat2, used version: HISAT2/2.2.1-gompi-2021a

#Indexing step
#===========
#Before doing the mapping we need to convert our fasta file into reference indexes 


#We go into the directory ref
cd /data/users/skatouche/rnaseq_project_skatouche/resources/ref
#we need to gunzip the file to be able to execute command on it
#gunzip Mus_musculus.GRCm39.dna.primary_assembly.fa.gz


#====1.Creation of the directory
mkdir -p /data/users/skatouche/rnaseq_project_skatouche/resources/ref/index/

#====2.We define variables containing the input and output paths 
reference_sequence_fasta="Mus_musculus.GRCm39.dna.primary_assembly.fa" #input directory
index_basename="/data/users/skatouche/rnaseq_project_skatouche/resources/ref/index/index_mouse" #output directory

#===3. HISAT2 is run within the apptainer container
apptainer exec --bind /data/ /containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif hisat2-build $reference_sequence_fasta $index_basename
