# The Expression of RASSFs in Response to Radiation Therapy in Primary and Metastatic Melanoma

## 📋 Project Overview

This study investigates the expression patterns of RASSF family genes (RASSF1-10) in melanoma patients, with a focus on:
- Response to radiation therapy
- Differences between primary and metastatic melanoma
- Potential biomarkers for melanoma progression

## 🧬 Original Hypothesis vs Findings

**Initial Hypothesis**: Based on previous studies showing RASSF9 upregulation in sun-exposed skin, we hypothesized that RASSF9 would show significant expression differences in melanoma patients receiving radiotherapy versus those not receiving treatment.
Key Reference: Kita R, Fraser HB. Local Adaptation of Sun-Exposure-Dependent Gene Expression Regulation in Human Skin. PLoS Genet. 2016 Oct 19;12(10):e1006382. doi: 10.1371/journal.pgen.1006382. PMID: 27760139; PMCID: PMC5070784.

**Key Finding**: Contrary to our hypothesis, RASSF9 expression did not show significant differences between radiation therapy groups. However, we discovered that other RASSF family members (particularly RASSF4, RASSF5, and RASSF10) show highly significant differential expression between primary and metastatic melanoma.

## 📊 Dataset Source

**Primary Dataset**: TCGA-SKCM (The Cancer Genome Atlas - Skin Cutaneous Melanoma)
- **Data Category**: Transcriptome Profiling
- **Data Type**: Gene Expression Quantification
- **Workflow Type**: STAR - Counts
- **Sample Size**: 473 melanoma samples (primary and metastatic)
- **Access**: Publicly available through NCI Genomic Data Commons

**Clinical Variables Extracted**:
- Radiation therapy status
- Chemotherapy treatment
- Immunotherapy treatment
- Tumor type (primary vs metastatic)
- Patient survival data

## 🔍 Methodology

### Data Acquisition
- Used TCGAbiolinks R package to query and download TCGA-SKCM data
- Extracted raw counts and normalized TPM values
- Processed clinical data to extract treatment information

### Gene Selection
Focused on the complete RASSF family:
- RASSF1, RASSF2, RASSF3, RASSF4, RASSF5
- RASSF6, RASSF7, RASSF8, RASSF9, RASSF10

### Statistical Analysis
- Wilcoxon rank-sum tests for group comparisons
- Multiple testing correction (Benjamini-Hochberg)
- Correlation analysis between RASSF genes
- Visualization using ggplot2 and pheatmap

## 📈 Key Results

### Most Significant Findings:
1. **RASSF4**: p = 2.3e-11, Log2FC = 1.52 (UPREGULATED in metastasis)
2. **RASSF5**: p = 4.1e-09, Log2FC = 1.78 (UPREGULATED in metastasis)  
3. **RASSF10**: p = 6.2e-07, Log2FC = -1.15 (DOWNREGULATED in metastasis)

### Radiation Therapy Analysis:
- No significant differences in RASSF9 expression between radiation therapy groups
- Limited sample size for radiation treatment subgroup

## 🧪 Technical Implementation

### R Packages Used:
- `TCGAbiolinks`: Data download and processing
- `SummarizedExperiment`: Data structure handling
- `ggplot2`: Visualization
- `reshape2`: Data transformation
- `dplyr`: Data manipulation

### Code Structure:
1. Data query and download
2. Clinical data processing and treatment variable extraction
3. RASSF gene expression extraction
4. Statistical analysis and visualization
5. Results export and reporting

## 📁 Files Description

- `scripts/rassf_analysis.R`: Complete analysis pipeline
- `results/RASSF_gene_analysis_final_results.csv`: Comprehensive statistical results
- `results/figures/`: All generated visualizations
- `data/`: (Empty - contains reference to external TCGA data)

## 🎯 Research Implications

1. **RASSF4 and RASSF5** are promising biomarkers for melanoma metastasis
2. **RASSF10** may function as a tumor suppressor in melanoma progression
3. The RASSF family shows complex, coordinated regulation in cancer metastasis
4. These genes represent potential therapeutic targets for metastatic melanoma

## ➡️ Next Steps

1. Validate findings in independent melanoma cohorts
2. Investigate molecular mechanisms of RASSF4/5 in metastasis
3. Explore RASSF10's potential tumor suppressor role
4. Examine protein expression levels via immunohistochemistry
5. Functional studies using in vitro/in vivo models

## 👥 Authors

Samson Kosemani
University of Sao Paulo, Brazil

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- The Cancer Genome Atlas (TCGA) for providing the melanoma dataset
- Bioconductor for maintaining the TCGAbiolinks package
- Researchers who contributed to the original RASSF9 sun-exposure study that inspired this work# RASSFs-expression-melanoma-radiotherapy
Analysis of RASSF gene expression in melanoma in response to radiation therapy
