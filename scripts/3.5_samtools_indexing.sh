#!/usr/bin/env bash
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=4000M
#SBATCH --time=01:00:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=index_BAM
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error

#====1) We define variables containing the paths 
sorted_bam="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam/bam_sorted" 
#===2) We set a loop that iterate over each sorted bam file
for i in "${sorted_bam}"/*.sorted.bam; do
    apptainer exec --bind /data/ /containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif samtools index "$i" 
done


# results:
