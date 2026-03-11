#!/usr/bin/env bash
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=8000MB
#SBATCH --time=05:00:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=mapping
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error 

#Goal =>mapping the fastqc reads
#tool used : hisat2
#parameter used: rna strandness RF
 
#===1) creation of a sam subdirectory within mapping_results directory
mkdir -p  /data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/sam
#-----------------------------------------------------------------------------------------------------------------------------------------
#===2) We define the variables which contains the differents pathways
READS_DIR="/data/courses/rnaseq_course/toxoplasma_de/reads_Lung" #the reads for the lung samples
index_basename="/data/users/skatouche/rnaseq_project_skatouche/resources/ref/index/index_mouse" # the indexed referenced genome 
mapping_results="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/sam/" # where the sam files are going
#------------------------------------------------------------------------------------------------------------------------------------------
#===3) We set a loop that iterate over each sample file
for R1 in "$READS_DIR"/*_1.fastq.gz; do     
    SAMPLE=$(basename "$R1" _1.fastq.gz)  # creation of a variable SAMPLE to keep only the name of the file without the extension
    R2="$READS_DIR/${SAMPLE}_2.fastq.gz"
    apptainer exec --bind /data/ /containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif hisat2 -x "$index_basename" -1 "${R1}" -2 "${R2}" -S "$mapping_results/${SAMPLE}.sam" -p "$SLURM_CPUS_PER_TASK" --rna-strandness RF
done

#key parameter:
#-rna-strandness :RF-> to take into account the direction of the strand for the sequence assignments 
#------------------------------------------------------------------------------------------------------------------------------------------









