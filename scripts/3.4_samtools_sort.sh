#!/usr/bin/env bash
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=25000M
#SBATCH --time=01:30:00
#SBATCH --partition=pibu_el8
#SBATCH --job-name=sort_BAM
#SBATCH --mail-user=sofia.katouche@students.unibe.ch
#SBATCH --output=/data/users/skatouche/rnaseq_project_skatouche/logs/out/%j.o
#SBATCH --error=/data/users/skatouche/rnaseq_project_skatouche/logs/err/%j.e
#SBATCH --mail-type=end,error


#Goal  => sort the BAM files
#sorting the bam format by genomic coordinates

#tool used :samtool sort
#===1) creation of a bam_sorted subdirectory within bam directory
mkdir -p /data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam/bam_sorted

#===2) We define the variables which contains the differents pathways
mappedReads_bam="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam" #input directory
sorted_bam="/data/users/skatouche/rnaseq_project_skatouche/results/mapping_results/bam/bam_sorted" #output directory
#----------------------------------------------------------------------------------------------------------

#===3) We set a loop that iterate over each bam file
for i in "$mappedReads_bam"/*.bam; do
    SAMPLE=$(basename "$i" .bam)
    apptainer exec --bind /data/ /containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif samtools sort -m 2500M -@ $SLURM_CPUS_PER_TASK -o "${sorted_bam}/${SAMPLE}.sorted.bam" "$i"
    #the output sorted file -T ${sorted_bam_dir}/${SAMPLE}_temp  ${mappedReads_bam}/${SAMPLE}.bam 
    # the input unsorted files we wanna sort
done
# parameters used:
# -m memory 
# -@ threads
# -o output file
#---------------------------------------------------------------------------