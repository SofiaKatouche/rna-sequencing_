#!/usr/bin/env bash
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=1000M
#SBATCH --time=02:30:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=featurecounts
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error


#Goal ->  produce a table of counts containing the number of reads per gene in each sample
#====1) Creation of a count subdirectory within the mapping_results directory
mkdir -p /data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/counts
#------------------------------------------------------------

#====2) We define variables containing the paths 
bam_dir="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam/"
annotation_file="/data/users/skatouche/rnaseq_project_skatouche/resources/annot/Mus_musculus.GRCm39.115.gtf" # annotation file must be unzipped before executing the script 
OUT_DIR="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/counts/" #output directory
#---------------------------------------------------------------------------

#====3) We load the module Subread containing the featureCounts program
module load Subread/2.0.3-GCC-10.3.0
featureCounts -p -O  -s 2  -T $SLURM_CPUS_PER_TASK -a "$annotation_file" -o "$OUT_DIR"/featureCounts_lung.txt "$bam_dir"/*.bam 

#option used:
# -p for paired-end
# -s strandness setting is 2 here cause we have reversely stranded reads
# -T number of threads used
# -a gtf file (genome annotation)
# -o output file
# -O allow overlaps
#--------------------------------------------------------------------------------
#output: 
#After execution of the script we get 2 files
# 1) a file featureCounts_lung.txt containing a matrix of counts
#that summarize all the sample( in columns) and all the genes (in rows)
# 2) a file featureCounts_lung.txt.summary with the number of assigned reads and the number of unassigned reads split in different types