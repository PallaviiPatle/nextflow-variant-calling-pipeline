# Variant Calling Pipeline

## Overview

This project implements a basic Nextflow pipeline for the analysis of single-end DNA sequencing data. The pipeline performs quality control, read trimming, alignment to a reference genome, and variant calling.

---

## Pipeline Workflow

Raw FASTQ
↓
FastQC (Raw Reads)
↓
Read Trimming
↓
FastQC (Trimmed Reads)
↓
Read Alignment
↓
SAM to BAM Conversion
↓
Sorting and Indexing
↓
Variant Calling

---

## Pipeline Steps

### Step 1: Raw Read Quality Control

Quality assessment of raw FASTQ reads is performed using FastQC. This step generates reports for base quality, GC content, and adapter contamination.

**Tool:** FastQC

---

### Step 2: Read Trimming

Low-quality bases and adapter sequences are removed from the reads to improve downstream analysis.

**Tool:** Cutadapt (Single-end)

---

### Step 3: Quality Control After Trimming

FastQC is run again on the trimmed reads to confirm improvement in read quality after trimming.

**Tool:** FastQC

---

### Step 4: Read Alignment

Trimmed reads are aligned to the reference genome (chr22) using BWA. The output is generated in SAM format.

**Tool:** BWA

---

### Step 5: SAM to BAM Conversion

The SAM file is converted into BAM format for efficient storage and processing.

**Tool:** Samtools

---

### Step 6: Sorting and Indexing

The BAM file is sorted based on genomic coordinates and indexed to allow fast access.

**Tool:** Samtools

---

### Step 7: Variant Calling

Variants are identified from the processed BAM files and written to a VCF file.

**Tool:** BCFtools

---

## Input Data

Single-end FASTQ file

```
data/Sample.fastq.gz
```

Reference genome

```
reference/chr22.fa
```

Input data is not included in the GitHub repository.

---

## Output Data

* FastQC reports (raw and trimmed)
* Trimmed FASTQ file
* BAM files (sorted and indexed)
* VCF file containing variants

All outputs are generated inside:

```
work/                (intermediate files)
results/variants/    (final output)
```

---

## Project Structure

```
my_pipeline/
├── main.nf
├── nextflow.config
├── README.md
│
├── modules/
│   ├── fastqc.nf
│   ├── cutadapt.nf
│   ├── alignment.nf
│   ├── sam_to_bam.nf
│   ├── sort_bam.nf
│   └── variant_calling.nf
│
└── workflows/
    └── workflow.nf
```

---

## How to Run the Pipeline

```
nextflow run main.nf
```

Resume run:

```
nextflow run main.nf -resume
```

---

## How to Clone the Repository

```
git clone https://github.com/PallaviiPatle/nextflow-variant-calling-pipeline.git
cd my_pipeline
```

---
