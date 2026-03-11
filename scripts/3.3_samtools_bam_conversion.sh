#!/usr/bin/env bash
#SBATCH --cpus-per-task=2
#SBATCH --mem-per-cpu=4000MB
#SBATCH --time=03:30:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=sam_to_bam
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error


#Tool used : samtools view
#Goal => Conversion of sam files to bam #SAM files are very large text files, so we transform them to a compressed binary format -> BAM format

#-------------------------------------------------------------------------------------------------------------------
#====1) Creation of a BAM subdirectory within the mapping_results directory
mkdir -p /data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam #output path

#--------------------------------------------------------------------------------------------------------------------
#====2) We define variables containing the paths s
mappedReads_sam=/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/sam 
mappedReads_bam=/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam 
#--------------------------------------------------------------------------------------------------------------------
#====3) Loop over each sam files created previously in the mapping step
for i in "$mappedReads_sam"/*.sam; do
    SAMPLE=$(basename "$i" .sam)
#====4)Convert the mapped reads files in sam format to bam format
    apptainer exec --bind /data/ /containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif samtools view -hbS "$i" > "${mappedReads_bam}/${SAMPLE}.bam"

done
# key option:
# -hbs (-h for header), (-b for BAM ouptut), (-S for SAM input)

#-----------------------------------------------------------------------------

