# Differentially expressed genes from bulk RNA-seq data of mouse lung samples infected by *Toxoplasma gondii*

## Overview of the project
Characterise the transcriptomic profile of mouse lung tissue after
an infection by Toxoplasma Gondii using bulk RNA-seq and differential expression analysis, to corroborate the findings of a study conducted by Singhania et
al. in 2019.
## Metadata
- **Animal**: mice (strain C57BL/6)
- **2 backgrounds** : WT and DKO(Ifnar-/-×Ifngr-/-)
- **2 experimental conditions**: infected vs control
- **Parasite**: T.gondii
- **Tissue** : Lung (ME-49)
- **Sample size**: 15 
```text
**Sample**       **Group**
----------      ------------
SRR7821918      Lung_WT_Case
SRR7821919      Lung_WT_Case
SRR7821920      Lung_WT_Case
SRR7821921      Lung_WT_Case
SRR7821922      Lung_WT_Case
SRR7821923  	Lung_DKO_Case
SRR7821924  	Lung_DKO_Case
SRR7821925  	Lung_DKO_Case
SRR7821927  	Lung_DKO_Case
SRR7821937      Lung_WT_Control
SRR7821938      Lung_WT_Control
SRR7821939      Lung_WT_Control
SRR7821940  	Lung_DKO_Control
SRR7821941  	Lung_DKO_Control
SRR7821942  	Lung_DKO_Control

samples files were accessed with this path: /data/courses/rnaseq_course/toxoplasma_de/reads_Lung
```
## Librairies and sequencing 
- The libraries preparation=> strand-specific protocol.
- Paired-end sequencing mode with Illumina HiSeq 4000.

## External resources
Ensembl database for Mus musculus(version: GRCm39.115)
1) fa file for the reference genome (for the mapping)
2) gtf annotation file for the annotated genome (for the counting)

## Summary of the workflow
The reads were mapped and counted. Then, an exploratory and differential expression analysis was
performed, as well as an ORA.

## Pipeline and tools version
### Quality check:
- FastQC version 0.12.1
### Mapping
- HISAT2 (version 2.2.1-gompi-2021a) tool for alignment 
- SAMTOOLS(version 1.20) tool for format conversion, indexing, sorting
### counting of the genes
- FeatureCounts from Subread/2.03-GCC-10.3.0 version for counting number of reads per gene
### Exploratory and Differential expression analysis
The exploratory and differential expression analysis have been realised on R studio(4.5.2)
- DESeq2_1.50.2(Ecosystem: Bioconductor version 3.22 (BiocManager_1.30.27 as installation manager))
### ORA
- clusterProfiler v4.18.4 tool
- org.Mm.eg.db_3.22.0  data base
- AnnotationDbi_1.72.0 function

### Plots:
Heatmap was generated with: pheatmap_1.0.13            
ORA plot were generated with: enrichplot_1.30.4   
normalized count plot were generated with: ggplot2_4.0.1 
Volcano plot were generated with: EnhancedVolcano_1.28.2
## Repository Structure
```text
├── README.md                          # Project overview
├── .gitignore                         # list of ignored directories,data,results
├── data/                              # Resources (gitignored) untracked
│   └── resources/                     # Reference/annotation files, metadata, etc.
├── scripts/                           
│   ├── 1.fastqc.sh                    # Quality check of each sample
│   ├── 2.multiqc.sh                   # gathering of the quality check information of all samples
│   ├── 3.0Download.sh                 # Download of the annotation and reference file script
│   ├── 3.1Hisat2_indexing.sh          # Reference index
│   ├── 3.2hisat2_mapping.sh           # Read alignement to the reference genome
│   ├── 3.3_samtools_bam_conversion.sh # Conversion SAM to BAM
│   ├── 3.4_samtools_sort.sh           # Bam sorting
│   ├── 3.5_samtools_indexing.sh       # Indexation of sorted bam
│   └── 4.Feature_counts.sh            # Counting
    └── DESeq2_and_ORA_script/
        ├── .gitkeep
        └── DESeq2_ORA_Katouche.Rmd    # Rmd script containing DE and ORA analyses
           
├── Intermediate_results/              # Outputs (gitignored) Untracked
│   ├── Fastqc_output/                 # FastQC output (test) 
│   ├── QC_output         /            # FastQC output 
│   └── mapping_results/               # Mapping outputs (hisat2/samtools)
├── logs/                              # Cluster / script logs (gitignored) untracked
│   ├── err/                           # stderr logs
│   └── out/                           # stdout logs
├── Final_Results/
│   ├── multiqc_report.html            # multiQC report
│   └── counts/                        # Count summary and table
│       ├── featureCounts_lung.txt
│       └── featureCounts_lung.txt.summary
```