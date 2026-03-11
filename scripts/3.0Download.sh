#!/usr/bin/env bash

#Goal: to download the latest references genome sequence and associated annotation from ensemble website: https://www.ensembl.org/info/data/ftp/index.html
#Species: Mus musculus
#Tool used : wget


###1.Creation of the directories
mkdir -p "/data/users/skatouche/rnaseq_project_skatouche/resources/ref"
mkdir -p "/data/users/skatouche/rnaseq_project_skatouche/resources/annot"

#------------------------------------------------------------------
####2. Download reference genome(FASTA format)
#We go indide the ref directory
cd "/data/users/skatouche/rnaseq_project_skatouche/resources/ref"
# We download of the reference genome of Mus musculus inside the reference directory
wget https://ftp.ensembl.org/pub/release-115/fasta/mus_musculus/dna/Mus_musculus.GRCm39.dna.primary_assembly.fa.gz

#------------------------------------------------------------------
#####3. Download the annotation genome(GTF) 
#we go inside the annot directory
cd "/data/users/skatouche/rnaseq_project_skatouche/resources/annot"
#We download the annotation file inside
wget https://ftp.ensembl.org/pub/release-115/gtf/mus_musculus/Mus_musculus.GRCm39.115.gtf.gz


####4. Checking if our files are intact after the download by comparing their checksums with the checksum values in ensembl website
######4.1 checksum of reference genome file
cd "/data/users/skatouche/rnaseq_project_skatouche/resources/ref"
sum Mus_musculus.GRCm39.dna.primary_assembly.fa.gz #we get 16996 787519
#This file stayed intact, we get the same value than in the CHECKSUMS


######4.2 checksum of our annotation file
cd "/data/users/skatouche/rnaseq_project_skatouche/resources/annot"
sum Mus_musculus.GRCm39.115.gtf.gz 
#48874 40705
#This file stayed intact, we get the same value than in the CHECKSUMS
