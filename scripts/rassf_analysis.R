# Install and load packages
if (!require("BiocManager", quietly = TRUE))
  install.packages("BiocManager")
BiocManager::install("TCGAbiolinks")
library(TCGAbiolinks)

# Query and download SKCM RNA-seq data
query <- GDCquery(
  project = "TCGA-SKCM",
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts" # You want the raw counts for analysis
)
GDCdownload(query)
data <- GDCprepare(query)

# This 'data' object is a SummarizedExperiment containing:
# - counts: The raw expression matrix (genes x samples)
# - clinical data: Access via data@colData


# Extract counts matrix and convert to a data frame
counts_matrix <- as.data.frame(assay(data))

# Extract clinical data
clinical_data <- as.data.frame(colData(data))

# Subset clinical data to find relevant columns: Look for 'radiation_therapy', 'pharmaceutical_therapy', etc.
# This requires careful examination of the clinical data structure.
View(clinical_data[, 1:20]) # Look at the first 20 columns to find relevant ones











# Convert the clinical data to a standard data frame for easier viewing
clinical_data <- as.data.frame(colData(data))

# See all the column names. Look for words like 'radiation', 'therapy', 'treatment', 'pharmaceutical', 'drug'
colnames(clinical_data)

# Get a better look by printing the first few values of columns that might be relevant
# Example: if you see a column named 'radiation_therapy'
table(clinical_data$radiation_therapy, useNA = 'always')

# If the column names aren't obvious, you can search for them
grep("radiation", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("chemo", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("drug", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("treatment", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("pharmaceutical", colnames(clinical_data), ignore.case = TRUE, value = TRUE)

# Look at the structure of promising columns
# For example, if 'radiation_therapy' is a column:
summary(factor(clinical_data$radiation_therapy))






library(TCGAbiolinks)
query <- GDCquery(
  project = "TCGA-SKCM",
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts"
)


GDCdownload(query)
data <- GDCprepare(query)


counts_matrix <- as.data.frame(SummarizedExperiment::assay(data))
clinical_data <- as.data.frame(SummarizedExperiment::colData(data))




















# Look at the names of all the columns in the clinical data
colnames(clinical_data)

# This will print a VERY long list. Look for keywords.
# Let's search for columns related to therapy in that list:
grep("radiation", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("chemo", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("drug", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("treatment", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("pharmaceutical", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("therapy", colnames(clinical_data), ignore.case = TRUE, value = TRUE)

# When you find a promising column (e.g., 'radiation_therapy'), examine its values:
# This shows you how many "yes", "no", and missing values exist.
table(clinical_data$radiation_therapy, useNA = 'always')

# Do the same for any chemotherapy-related column you find.
# For example, you might find 'primary_therapy_outcome_success' or 'drug_name').
# Show me the output of these commands!


















# Load the libraries explicitly
library(SummarizedExperiment) # This provides colData(), assay(), rowData()
library(TCGAbiolinks) # This will also load SummarizedExperiment, but we're being safe.

# Now, check if the functions are available
# This should work now:
colData
assay





# Define your query again
query <- GDCquery(
  project = "TCGA-SKCM",
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts"
)

# This will quickly load the data from your local files
data <- GDCprepare(query)

# Create the clinical_data data frame
clinical_data <- as.data.frame(SummarizedExperiment::colData(data))







# 1. See all column names (this will be a long list)
colnames(clinical_data)

# 2. Search for therapy-related columns
grep("radiation", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("chemo", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("drug", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("treatment", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("pharmaceutical", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("therapy", colnames(clinical_data), ignore.case = TRUE, value = TRUE)

# 3. If you find promising columns, examine their values
# For example, if you find 'radiation_therapy':
if("radiation_therapy" %in% colnames(clinical_data)) {
  table(clinical_data$radiation_therapy, useNA = 'always')
}

# Or if you find 'drug_name' or similar:
if("drug_name" %in% colnames(clinical_data)) {
  head(clinical_data$drug_name)
}







# Create the clinical_data data frame from the prepared data
clinical_data <- as.data.frame(SummarizedExperiment::colData(data))

# Now run the search commands to find therapy-related columns:
# 1. See all column names (this will be a long list)
colnames(clinical_data)

# 2. Search for therapy-related columns
grep("radiation", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("chemo", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("drug", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("treatment", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("pharmaceutical", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("therapy", colnames(clinical_data), ignore.case = TRUE, value = TRUE)




# First, create the clinical_data data frame from the prepared data
clinical_data <- as.data.frame(SummarizedExperiment::colData(data))

# Now check that it worked by looking at its dimensions
dim(clinical_data)

# Now run the search commands to find therapy-related columns:
# 1. See all column names (this will be a long list)
colnames(clinical_data)

# 2. Search for therapy-related columns
grep("radiation", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("chemo", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("drug", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("treatment", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("pharmaceutical", colnames(clinical_data), ignore.case = TRUE, value = TRUE)
grep("therapy", colnames(clinical_data), ignore.case = TRUE, value = TRUE)







# Examine the treatments column
print("Treatments column overview:")
table(clinical_data$treatments, useNA = 'always')

# Examine the prior_treatment column
print("Prior treatment column overview:")
table(clinical_data$prior_treatment, useNA = 'always')

# Let's look at the structure of the treatments column more closely
print("First few entries in treatments column:")
head(clinical_data$treatments)

# Since 'treatments' might be a list column, let's check its class
print("Class of treatments column:")
class(clinical_data$treatments)

# If it's a list, we might need to unpack it differently
if(is.list(clinical_data$treatments)) {
  print("Treatments column is a list - let's examine its structure:")
  
  
  
  
  
  
  

  # Examine the structure of the treatments column
  print("Structure of treatments column:")
  str(clinical_data$treatments)
  
  # Check the class and dimensions
  print("Class of treatments column:")
  class(clinical_data$treatments)
  print("Dimensions of treatments column:")
  dim(clinical_data$treatments)
  
  # Look at the first few rows to understand its structure
  print("First few rows of treatments data:")
  head(clinical_data$treatments)
  
  # Check the column names within the treatments data frame
  print("Column names within treatments data:")
  if(is.data.frame(clinical_data$treatments)) {
    colnames(clinical_data$treatments)
  }
  
  # Let's also check the prior_treatment column which might be simpler
  print("Prior treatment column:")
  table(clinical_data$prior_treatment, useNA = 'always')
  str(clinical_data$treatments[1:5]) # Look at first 5 entries
}









# Function to extract treatment information from the nested data
extract_treatment_info <- function(treatment_list) {
  if(is.null(treatment_list)) return(NA)
  
  treatments <- character()
  for(i in seq_along(treatment_list)) {
    if(!is.null(treatment_list[[i]])) {
      treatment_type <- unique(treatment_list[[i]]$treatment_type)
      treatments <- c(treatments, treatment_type)
    }
  }
  
  if(length(treatments) == 0) return(NA)
  return(paste(unique(treatments), collapse = "; "))
}

# Apply the function to extract treatment information
clinical_data$treatment_summary <- sapply(clinical_data$treatments, extract_treatment_info)

# Check the results
print("Treatment summary:")
table(clinical_data$treatment_summary, useNA = 'always')

# Create a simple radiation therapy indicator
clinical_data$received_radiation <- grepl("Radiation", clinical_data$treatment_summary, ignore.case = TRUE)
clinical_data$received_radiation[is.na(clinical_data$received_radiation)] <- FALSE

print("Patients who received radiation therapy:")
table(clinical_data$received_radiation, useNA = 'always')

# Create a simple chemotherapy indicator
clinical_data$received_chemotherapy <- grepl("Chemotherapy|Pharmaceutical", clinical_data$treatment_summary, ignore.case = TRUE)
clinical_data$received_chemotherapy[is.na(clinical_data$received_chemotherapy)] <- FALSE

print("Patients who received chemotherapy:")
table(clinical_data$received_chemotherapy, useNA = 'always')










# Check the exact class and structure of the treatments column
print("Class of treatments column:")
class(clinical_data$treatments)

print("Structure of first few elements:")
str(clinical_data$treatments[1:5])

# Let's look at the first element to understand the structure
print("First treatment element:")
print(clinical_data$treatments[[1]])










# Create a function to extract treatment information correctly
extract_treatment_info <- function(treatment_df) {
  if(is.null(treatment_df) || nrow(treatment_df) == 0) return(NA)
  
  # Extract all treatment types
  treatment_types <- unique(treatment_df$treatment_type)
  
  if(length(treatment_types) == 0) return(NA)
  return(paste(treatment_types, collapse = "; "))
}

# Apply the function to extract treatment information
clinical_data$treatment_summary <- sapply(clinical_data$treatments, extract_treatment_info)

# Check the results
print("Treatment summary:")
table(clinical_data$treatment_summary, useNA = 'always')

# Create simple treatment indicators
clinical_data$received_radiation <- grepl("Radiation", clinical_data$treatment_summary, ignore.case = TRUE)
clinical_data$received_radiation[is.na(clinical_data$received_radiation)] <- FALSE

clinical_data$received_chemotherapy <- grepl("Chemotherapy|Pharmaceutical", clinical_data$treatment_summary, ignore.case = TRUE)
clinical_data$received_chemotherapy[is.na(clinical_data$received_chemotherapy)] <- FALSE

clinical_data$received_immunotherapy <- grepl("Immunotherapy", clinical_data$treatment_summary, ignore.case = TRUE)
clinical_data$received_immunotherapy[is.na(clinical_data$received_immunotherapy)] <- FALSE

print("Patients who received radiation therapy:")
table(clinical_data$received_radiation, useNA = 'always')

print("Patients who received chemotherapy:")
table(clinical_data$received_chemotherapy, useNA = 'always')

print("Patients who received immunotherapy:")
table(clinical_data$received_immunotherapy, useNA = 'always')











# Check the prior_treatment column
print("Prior treatment status:")
table(clinical_data$prior_treatment, useNA = 'always')

# Check sample types
print("Sample types:")
table(clinical_data$sample_type, useNA = 'always')

print("Tumor definitions:")
table(clinical_data$definition, useNA = 'always')

print("Short letter codes (TP=primary, TM=metastatic):")
table(clinical_data$shortLetterCode, useNA = 'always')











# Get the rowData to find RASSF genes
gene_info <- as.data.frame(SummarizedExperiment::rowData(data))

# Find RASSF genes
rassf_genes <- c("RASSF1", "RASSF2", "RASSF3", "RASSF4", "RASSF5", "RASSF6", 
                 "RASSF7", "RASSF8", "RASSF9", "RASSF10")

# Find which rows contain RASSF genes
rassf_rows <- gene_info[gene_info$external_gene_name %in% rassf_genes, ]
print("RASSF genes found:")
print(rassf_rows)

# Extract normalized expression data (using TPM)
normalized_counts <- SummarizedExperiment::assay(data, "tpm_unstrand")

# Get RASSF expression
rassf_expression <- normalized_counts[rownames(normalized_counts) %in% rownames(rassf_rows), ]
rassf_expression_t <- t(rassf_expression)

# Add to clinical data
analysis_df <- cbind(clinical_data, rassf_expression_t)

# Now let's do some basic analysis!
# Load ggplot2 for plotting
library(ggplot2)
library(reshape2)

# Example: Compare RASSF9 expression between patients who received radiation vs those who didn't
ggplot(analysis_df, aes(x = received_radiation, y = RASSF9, fill = received_radiation)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Radiation Therapy Status",
       x = "Received Radiation Therapy",
       y = "TPM Expression") +
  scale_fill_manual(values = c("FALSE" = "lightblue", "TRUE" = "lightcoral"))

# Compare RASSF9 expression in metastatic vs primary tumors
ggplot(analysis_df, aes(x = shortLetterCode, y = RASSF9, fill = shortLetterCode)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Tumor Type",
       x = "Tumor Type",
       y = "TPM Expression") +
  scale_fill_manual(values = c("TP" = "lightgreen", "TM" = "orange", "NT" = "gray", "TAM" = "pink"))

# Statistical test for radiation therapy
radiation_test <- wilcox.test(RASSF9 ~ received_radiation, data = analysis_df)
print("Wilcoxon test for RASSF9 expression by radiation therapy:")
print(radiation_test)

# Statistical test for tumor type (primary vs metastatic)
tumor_test <- wilcox.test(RASSF9 ~ shortLetterCode %in% c("TP", "TM"), data = analysis_df)
print("Wilcoxon test for RASSF9 expression by tumor type:")
print(tumor_test)

















# First, install the missing package
install.packages("reshape2")

# Check all column names in rowData
print("Column names in rowData:")
colnames(gene_info)

# Look for columns that might contain gene names
print("First few rows of gene_info:")
head(gene_info)

# Try different common column names for gene symbols
# Common column names: "gene_name", "external_gene_name", "symbol", "hgnc_symbol", "gene_symbol"
print("Checking for RASSF genes in different columns:")

# Check gene_name column
if("gene_name" %in% colnames(gene_info)) {
  rassf_rows <- gene_info[gene_info$gene_name %in% rassf_genes, ]
  print("Found in gene_name:")
  print(rassf_rows)
}

# Check external_gene_name column
if("external_gene_name" %in% colnames(gene_info)) {
  rassf_rows <- gene_info[gene_info$external_gene_name %in% rassf_genes, ]
  print("Found in external_gene_name:")
  print(rassf_rows)
}

# Check symbol column
if("symbol" %in% colnames(gene_info)) {
  rassf_rows <- gene_info[gene_info$symbol %in% rassf_genes, ]
  print("Found in symbol:")
  print(rassf_rows)
}

# Check hgnc_symbol column
if("hgnc_symbol" %in% colnames(gene_info)) {
  rassf_rows <- gene_info[gene_info$hgnc_symbol %in% rassf_genes, ]
  print("Found in hgnc_symbol:")
  print(rassf_rows)
}

# Check gene_symbol column
if("gene_symbol" %in% colnames(gene_info)) {
  rassf_rows <- gene_info[gene_info$gene_symbol %in% rassf_genes, ]
  print("Found in gene_symbol:")
  print(rassf_rows)
}

# If none work, let's search for RASSF in all character columns
print("Searching for RASSF in all character columns:")
for(col in colnames(gene_info)) {
  if(is.character(gene_info[[col]]) || is.factor(gene_info[[col]])) {
    if(any(grepl("RASSF", gene_info[[col]]))) {
      print(paste("Found RASSF in column:", col))
      rassf_matches <- gene_info[grepl("RASSF", gene_info[[col]]), ]
      print(rassf_matches[, c(col, "gene_id")])
    }
  }
}

















# Now that we found the RASSF genes, let's extract their expression data
rassf_rows <- gene_info[gene_info$gene_name %in% rassf_genes, ]
print("RASSF genes found:")
print(rassf_rows[, c("gene_name", "gene_id")])

# Extract normalized expression data (using TPM)
normalized_counts <- SummarizedExperiment::assay(data, "tpm_unstrand")

# Get RASSF expression - use the row names from rassf_rows
rassf_expression <- normalized_counts[rownames(normalized_counts) %in% rownames(rassf_rows), ]

# Check the dimensions
print("Dimensions of RASSF expression matrix:")
print(dim(rassf_expression))

# Transpose so rows are patients and columns are genes
rassf_expression_t <- t(rassf_expression)

# Add to clinical data
analysis_df <- cbind(clinical_data, rassf_expression_t)

# Now let's do some analysis!
library(ggplot2)
library(reshape2)

# 1. Compare RASSF9 expression between patients who received radiation vs those who didn't
ggplot(analysis_df, aes(x = received_radiation, y = RASSF9, fill = received_radiation)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Radiation Therapy Status",
       x = "Received Radiation Therapy",
       y = "TPM Expression") +
  scale_fill_manual(values = c("FALSE" = "lightblue", "TRUE" = "lightcoral"))

# 2. Compare RASSF9 expression in metastatic vs primary tumors
ggplot(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ], 
       aes(x = shortLetterCode, y = RASSF9, fill = shortLetterCode)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Tumor Type",
       x = "Tumor Type (TP=Primary, TM=Metastatic)",
       y = "TPM Expression") +
  scale_fill_manual(values = c("TP" = "lightgreen", "TM" = "orange"))

# 3. Statistical tests
# Radiation therapy
radiation_test <- wilcox.test(RASSF9 ~ received_radiation, data = analysis_df)
print("Wilcoxon test for RASSF9 expression by radiation therapy:")
print(radiation_test)

# Tumor type (primary vs metastatic)
tumor_type_df <- analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ]
tumor_test <- wilcox.test(RASSF9 ~ shortLetterCode, data = tumor_type_df)
print("Wilcoxon test for RASSF9 expression by tumor type:")
print(tumor_test)

# 4. Let's also look at all RASSF genes correlation with radiation
# Create a summary of mean expression for each treatment group
radiation_summary <- analysis_df %>%
  group_by(received_radiation) %>%
  summarise(across(all_of(rassf_genes), list(mean = mean, sd = sd), na.rm = TRUE))

print("RASSF gene expression summary by radiation therapy:")
print(radiation_summary)

# 5. Create a heatmap of RASSF gene expression patterns
# First, let's get the expression matrix for plotting
rassf_for_heatmap <- as.matrix(analysis_df[, rassf_genes])
rownames(rassf_for_heatmap) <- analysis_df$patient

# Simple correlation heatmap
cor_matrix <- cor(rassf_for_heatmap, use = "complete.obs")
heatmap(cor_matrix, 
        main = "Correlation between RASSF Family Genes",
        col = colorRampPalette(c("blue", "white", "red"))(100))















# Check the column names in the analysis_df to see what the RASSF columns are called
print("Column names in analysis_df:")
colnames(analysis_df)

# Look for columns that contain RASSF or the Ensembl IDs
print("Columns that might be RASSF genes:")
grep("RASSF|ENSG", colnames(analysis_df), value = TRUE)

# Let's check what the column names are in the rassf_expression_t
print("Column names in rassf_expression_t:")
colnames(rassf_expression_t)

# The columns are probably the Ensembl IDs. Let's map them back to gene names
# Create a mapping between Ensembl IDs and gene names
gene_mapping <- rassf_rows[, c("gene_id", "gene_name")]
print("Gene mapping:")
print(gene_mapping)

# Rename the columns in analysis_df to use gene names instead of Ensembl IDs
# First, let's find which columns correspond to which genes
rassf_cols <- colnames(analysis_df)[colnames(analysis_df) %in% rownames(rassf_rows)]
print("RASSF columns found:")
print(rassf_cols)

# Create a named vector for renaming
name_mapping <- setNames(rassf_rows$gene_name, rownames(rassf_rows))

# Rename the columns
colnames(analysis_df)[colnames(analysis_df) %in% names(name_mapping)] <- 
  name_mapping[colnames(analysis_df)[colnames(analysis_df) %in% names(name_mapping)]]

# Now check if RASSF9 column exists
print("RASSF9 column exists:")
"RASSF9" %in% colnames(analysis_df)

# Let's see all RASSF columns now
print("All RASSF columns:")
grep("RASSF", colnames(analysis_df), value = TRUE)

# Now try the analysis again
# 1. Compare RASSF9 expression between patients who received radiation vs those who didn't
ggplot(analysis_df, aes(x = received_radiation, y = RASSF9, fill = received_radiation)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Radiation Therapy Status",
       x = "Received Radiation Therapy",
       y = "TPM Expression") +
  scale_fill_manual(values = c("FALSE" = "lightblue", "TRUE" = "lightcoral"))

# 2. Compare RASSF9 expression in metastatic vs primary tumors
ggplot(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ], 
       aes(x = shortLetterCode, y = RASSF9, fill = shortLetterCode)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "RASSF9 Expression by Tumor Type",
       x = "Tumor Type (TP=Primary, TM=Metastatic)",
       y = "TPM Expression") +
  scale_fill_manual(values = c("TP" = "lightgreen", "TM" = "orange"))

# 3. Statistical tests
# Radiation therapy
radiation_test <- wilcox.test(RASSF9 ~ received_radiation, data = analysis_df)
print("Wilcoxon test for RASSF9 expression by radiation therapy:")
print(radiation_test)

# Tumor type (primary vs metastatic)
tumor_type_df <- analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ]
tumor_test <- wilcox.test(RASSF9 ~ shortLetterCode, data = tumor_type_df)
print("Wilcoxon test for RASSF9 expression by tumor type:")
print(tumor_test)
















# 4. Compare all RASSF genes between primary and metastatic tumors
# Create a melted dataframe for easier plotting
rassf_melted <- melt(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ], 
                     id.vars = "shortLetterCode",
                     measure.vars = grep("RASSF", colnames(analysis_df), value = TRUE))

ggplot(rassf_melted, aes(x = shortLetterCode, y = value, fill = shortLetterCode)) +
  geom_boxplot() +
  facet_wrap(~ variable, scales = "free_y", ncol = 3) +
  theme_minimal() +
  labs(title = "RASSF Family Expression by Tumor Type",
       x = "Tumor Type (TP=Primary, TM=Metastatic)",
       y = "TPM Expression") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# 5. Statistical tests for all RASSF genes by tumor type
rassf_genes <- grep("RASSF", colnames(analysis_df), value = TRUE)
tumor_test_results <- list()

for(gene in rassf_genes) {
  test <- wilcox.test(as.formula(paste(gene, "~ shortLetterCode")), 
                      data = analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), ])
  tumor_test_results[[gene]] <- test$p.value
}

print("P-values for RASSF genes by tumor type:")
print(sort(unlist(tumor_test_results)))

# 6. Correlation between RASSF genes
library(corrplot)
rassf_cor <- cor(analysis_df[, rassf_genes], use = "complete.obs")
corrplot(rassf_cor, method = "color", type = "upper", 
         title = "Correlation between RASSF Family Genes",
         mar = c(0, 0, 1, 0))

# 7. Check if any RASSF genes show differential expression with radiation therapy
radiation_test_results <- list()
for(gene in rassf_genes) {
  test <- wilcox.test(as.formula(paste(gene, "~ received_radiation")), 
                      data = analysis_df)
  radiation_test_results[[gene]] <- test$p.value
}

print("P-values for RASSF genes by radiation therapy:")
print(sort(unlist(radiation_test_results)))






# 8. Create publication-quality figures
library(ggpubr)

# A. Create a volcano plot for tumor type analysis
volcano_data <- data.frame(
  gene = names(tumor_test_results),
  p_value = -log10(unlist(tumor_test_results)),
  fold_change = sapply(rassf_genes, function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  })
)

ggplot(volcano_data, aes(x = log2(fold_change), y = p_value, label = gene)) +
  geom_point(size = 3, alpha = 0.7) +
  geom_text(vjust = -0.5, size = 3) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "red") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray") +
  theme_minimal() +
  labs(title = "Volcano Plot: RASSF Genes in Primary vs Metastatic Melanoma",
       x = "Log2 Fold Change (Metastatic/Primary)",
       y = "-Log10(P-value)")

# B. Create a heatmap of the top significant RASSF genes
library(pheatmap)
top_genes <- names(sort(unlist(tumor_test_results))[1:6]) # Top 6 most significant

# Prepare data for heatmap
heatmap_data <- as.matrix(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), top_genes])
rownames(heatmap_data) <- analysis_df$shortLetterCode[analysis_df$shortLetterCode %in% c("TP", "TM")]

pheatmap(t(heatmap_data),
         scale = "row",
         clustering_method = "complete",
         main = "Heatmap of Top RASSF Genes by Tumor Type",
         annotation_col = data.frame(Tumor_Type = analysis_df$shortLetterCode[analysis_df$shortLetterCode %in% c("TP", "TM")]),
         show_colnames = FALSE)

# C. Statistical summary table
library(dplyr)
summary_stats <- analysis_df %>%
  filter(shortLetterCode %in% c("TP", "TM")) %>%
  group_by(shortLetterCode) %>%
  summarise(across(all_of(top_genes), 
                   list(mean = ~mean(., na.rm = TRUE), 
                        sd = ~sd(., na.rm = TRUE)),
                   .names = "{.col}_{.fn}"))

print("Summary statistics for top RASSF genes:")
print(summary_stats)

# 9. Save results for your paper
write.csv(data.frame(Gene = names(tumor_test_results),
                     P_value = unlist(tumor_test_results),
                     Adjusted_P_value = p.adjust(unlist(tumor_test_results), method = "BH")),
          "RASSF_gene_analysis_results.csv", row.names = FALSE)

# 10. Check if expression correlates with survival
# (If you have survival data available)
if("days_to_death" %in% colnames(analysis_df) && "vital_status" %in% colnames(analysis_df)) {
  library(survival)
  library(survminer)
  
  # Example for RASSF4
  analysis_df$RASSF4_high <- analysis_df$RASSF4 > median(analysis_df$RASSF4, na.rm = TRUE)
  surv_fit <- survfit(Surv(days_to_death, vital_status == "Dead") ~ RASSF4_high, data = analysis_df)
  ggsurvplot(surv_fit, data = analysis_df, pval = TRUE,
             title = "Survival by RASSF4 Expression")
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  # Fix the heatmap annotation
  library(pheatmap)
  top_genes <- names(sort(unlist(tumor_test_results))[1:6]) # Top 6 most significant
  
  # Prepare data for heatmap - ensure we have the correct subset
  tm_tp_indices <- which(analysis_df$shortLetterCode %in% c("TP", "TM"))
  heatmap_data <- as.matrix(analysis_df[tm_tp_indices, top_genes])
  rownames(heatmap_data) <- analysis_df$patient[tm_tp_indices]
  
  # Create annotation data correctly
  annotation_col <- data.frame(
    Tumor_Type = analysis_df$shortLetterCode[tm_tp_indices]
  )
  rownames(annotation_col) <- analysis_df$patient[tm_tp_indices]
  
  # Create the heatmap
  pheatmap(t(heatmap_data),
           scale = "row",
           clustering_method = "complete",
           main = "Heatmap of Top RASSF Genes by Tumor Type",
           annotation_col = annotation_col,
           show_colnames = FALSE,
           show_rownames = TRUE)
  
  # Alternative: Use ggplot2 for more control
  library(reshape2)
  heatmap_gg <- melt(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), 
                                 c("shortLetterCode", top_genes)], 
                     id.vars = "shortLetterCode")
  
  ggplot(heatmap_gg, aes(x = variable, y = value, fill = shortLetterCode)) +
    geom_boxplot() +
    theme_minimal() +
    labs(title = "Top RASSF Genes Expression by Tumor Type",
         x = "RASSF Genes",
         y = "TPM Expression",
         fill = "Tumor Type") +
    theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
    scale_fill_manual(values = c("TP" = "blue", "TM" = "red"))
  
  # C. Statistical summary table - let's make it more informative
  summary_stats <- analysis_df %>%
    filter(shortLetterCode %in% c("TP", "TM")) %>%
    group_by(shortLetterCode) %>%
    summarise(across(all_of(top_genes), 
                     list(mean = ~mean(., na.rm = TRUE), 
                          sd = ~sd(., na.rm = TRUE),
                          median = ~median(., na.rm = TRUE)),
                     .names = "{.col}_{.fn}"))
  
  print("Summary statistics for top RASSF genes:")
  print(summary_stats)
  
  # Calculate fold changes and direction
  fold_changes <- sapply(top_genes, function(gene) {
    tm_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE)
    tp_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
    log2(tm_mean / tp_mean)
  })
  
  print("Log2 Fold Changes (Metastatic/Primary):")
  print(fold_changes)
  
  # D. Create a bar plot of fold changes
  fold_change_df <- data.frame(
    Gene = names(fold_changes),
    Log2FoldChange = fold_changes,
    Significance = -log10(unlist(tumor_test_results)[names(fold_changes)])
  )
  
  ggplot(fold_change_df, aes(x = reorder(Gene, Log2FoldChange), y = Log2FoldChange, 
                             fill = Log2FoldChange > 0)) +
    geom_bar(stat = "identity") +
    geom_text(aes(label = round(Log2FoldChange, 2)), vjust = -0.5) +
    theme_minimal() +
    labs(title = "RASSF Genes Fold Change in Metastatic vs Primary Melanoma",
         x = "RASSF Genes",
         y = "Log2 Fold Change (Metastatic/Primary)") +
    scale_fill_manual(values = c("TRUE" = "red", "FALSE" = "blue"),
                      name = "Upregulated in Metastasis") +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
  
  # E. Save comprehensive results
  results_df <- data.frame(
    Gene = names(tumor_test_results),
    P_value = unlist(tumor_test_results),
    Adjusted_P_value = p.adjust(unlist(tumor_test_results), method = "BH"),
    Fold_Change = sapply(names(tumor_test_results), function(gene) {
      mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
        mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
    }),
    Log2_Fold_Change = sapply(names(tumor_test_results), function(gene) {
      log2(mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
             mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE))
    })
  )
  
  write.csv(results_df, "RASSF_gene_analysis_comprehensive_results.csv", row.names = FALSE)
  
  print("Most significant findings:")
  print(results_df[results_df$Adjusted_P_value < 0.05, ])
}













# Fix the duplicate row names issue
library(pheatmap)
top_genes <- names(sort(unlist(tumor_test_results))[1:6]) # Top 6 most significant

# Prepare data for heatmap with unique row names
tm_tp_indices <- which(analysis_df$shortLetterCode %in% c("TP", "TM"))
heatmap_data <- as.matrix(analysis_df[tm_tp_indices, top_genes])

# Create unique row names by combining patient ID with sample type
unique_rownames <- paste(analysis_df$patient[tm_tp_indices], 
                         analysis_df$shortLetterCode[tm_tp_indices], sep = "_")
rownames(heatmap_data) <- unique_rownames

# Create annotation data
annotation_col <- data.frame(
  Tumor_Type = analysis_df$shortLetterCode[tm_tp_indices]
)
rownames(annotation_col) <- unique_rownames

# Create the heatmap
pheatmap(t(heatmap_data),
         scale = "row",
         clustering_method = "complete",
         main = "Heatmap of Top RASSF Genes by Tumor Type",
         annotation_col = annotation_col,
         show_colnames = FALSE,
         show_rownames = FALSE)  # Hide individual sample names for clarity

# Alternative: Use ggplot2 for a cleaner visualization
library(reshape2)
heatmap_gg <- melt(analysis_df[analysis_df$shortLetterCode %in% c("TP", "TM"), 
                               c("patient", "shortLetterCode", top_genes)], 
                   id.vars = c("patient", "shortLetterCode"))

# Calculate mean expression for each gene by tumor type for cleaner plot
mean_expression <- heatmap_gg %>%
  group_by(shortLetterCode, variable) %>%
  summarise(mean_expression = mean(value, na.rm = TRUE),
            sd_expression = sd(value, na.rm = TRUE))

ggplot(mean_expression, aes(x = variable, y = mean_expression, fill = shortLetterCode)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  geom_errorbar(aes(ymin = mean_expression - sd_expression, 
                    ymax = mean_expression + sd_expression),
                position = position_dodge(0.9), width = 0.25) +
  theme_minimal() +
  labs(title = "Mean RASSF Genes Expression by Tumor Type",
       x = "RASSF Genes",
       y = "Mean TPM Expression ± SD",
       fill = "Tumor Type") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  scale_fill_manual(values = c("TP" = "blue", "TM" = "red"))

# C. Comprehensive statistical summary
summary_stats <- analysis_df %>%
  filter(shortLetterCode %in% c("TP", "TM")) %>%
  group_by(shortLetterCode) %>%
  summarise(across(all_of(top_genes), 
                   list(mean = ~mean(., na.rm = TRUE), 
                        sd = ~sd(., na.rm = TRUE),
                        median = ~median(., na.rm = TRUE)),
                   .names = "{.col}_{.fn}"))

print("Summary statistics for top RASSF genes:")
print(summary_stats)

# Calculate fold changes
fold_changes <- sapply(top_genes, function(gene) {
  tm_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE)
  tp_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  log2(tm_mean / tp_mean)
})

print("Log2 Fold Changes (Metastatic/Primary):")
print(fold_changes)

# D. Create publication-ready volcano plot with better formatting
volcano_data <- data.frame(
  gene = names(tumor_test_results),
  p_value = -log10(unlist(tumor_test_results)),
  fold_change = sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  })
)

volcano_data$log2FC <- log2(volcano_data$fold_change)
volcano_data$significance <- ifelse(volcano_data$p_value > -log10(0.05), "Significant", "Not Significant")

ggplot(volcano_data, aes(x = log2FC, y = p_value, color = significance, label = gene)) +
  geom_point(size = 4, alpha = 0.7) +
  geom_text(aes(label = ifelse(p_value > -log10(0.05), gene, "")), 
            vjust = -0.5, hjust = 0.5, size = 3.5) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "red") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray") +
  theme_minimal() +
  labs(title = "RASSF Genes: Differential Expression in Metastatic vs Primary Melanoma",
       x = "Log2 Fold Change (Metastatic/Primary)",
       y = "-Log10(P-value)",
       color = "Significance") +
  scale_color_manual(values = c("Significant" = "red", "Not Significant" = "gray")) +
  theme(legend.position = "bottom")

# E. Save final results
results_df <- data.frame(
  Gene = names(tumor_test_results),
  P_value = unlist(tumor_test_results),
  Adjusted_P_value = p.adjust(unlist(tumor_test_results), method = "BH"),
  Fold_Change = sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  }),
  Log2_Fold_Change = log2(sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  }))
)

# Sort by significance
results_df <- results_df[order(results_df$P_value), ]

write.csv(results_df, "RASSF_gene_analysis_final_results.csv", row.names = FALSE)

print("Most significant RASSF genes in melanoma metastasis:")
print(head(results_df, 6))

print("Direction of change (positive = upregulated in metastasis):")
print(results_df$Log2_Fold_Change[1:6])




















# Load required packages explicitly
library(dplyr)
library(ggplot2)
library(reshape2)

# Fix the analysis with proper package references
top_genes <- names(sort(unlist(tumor_test_results))[1:6]) # Top 6 most significant

# C. Comprehensive statistical summary using base R instead of dplyr
summary_stats <- data.frame()
for(gene in top_genes) {
  tp_data <- analysis_df[analysis_df$shortLetterCode == "TP", gene]
  tm_data <- analysis_df[analysis_df$shortLetterCode == "TM", gene]
  
  summary_stats <- rbind(summary_stats, data.frame(
    Gene = gene,
    TP_Mean = mean(tp_data, na.rm = TRUE),
    TP_SD = sd(tp_data, na.rm = TRUE),
    TP_Median = median(tp_data, na.rm = TRUE),
    TM_Mean = mean(tm_data, na.rm = TRUE),
    TM_SD = sd(tm_data, na.rm = TRUE),
    TM_Median = median(tm_data, na.rm = TRUE)
  ))
}

print("Summary statistics for top RASSF genes:")
print(summary_stats)

# Calculate fold changes
fold_changes <- sapply(top_genes, function(gene) {
  tm_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE)
  tp_mean <- mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  log2(tm_mean / tp_mean)
})

print("Log2 Fold Changes (Metastatic/Primary):")
print(fold_changes)

# D. Create publication-ready volcano plot
volcano_data <- data.frame(
  gene = names(tumor_test_results),
  p_value = -log10(unlist(tumor_test_results)),
  fold_change = sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  })
)

volcano_data$log2FC <- log2(volcano_data$fold_change)
volcano_data$significance <- ifelse(volcano_data$p_value > -log10(0.05), "Significant", "Not Significant")

# Create the volcano plot
ggplot(volcano_data, aes(x = log2FC, y = p_value, color = significance, label = gene)) +
  geom_point(size = 4, alpha = 0.7) +
  geom_text(aes(label = ifelse(p_value > -log10(0.05), gene, "")), 
            vjust = -0.5, hjust = 0.5, size = 3.5) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "red") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray") +
  theme_minimal() +
  labs(title = "RASSF Genes: Differential Expression in Metastatic vs Primary Melanoma",
       x = "Log2 Fold Change (Metastatic/Primary)",
       y = "-Log10(P-value)",
       color = "Significance") +
  scale_color_manual(values = c("Significant" = "red", "Not Significant" = "gray")) +
  theme(legend.position = "bottom")

# E. Create bar plot of the top genes
# Prepare data for bar plot
bar_data <- data.frame()
for(gene in top_genes) {
  for(ttype in c("TP", "TM")) {
    values <- analysis_df[analysis_df$shortLetterCode == ttype, gene]
    bar_data <- rbind(bar_data, data.frame(
      Gene = gene,
      Tumor_Type = ttype,
      Mean_Expression = mean(values, na.rm = TRUE),
      SD = sd(values, na.rm = TRUE)
    ))
  }
}

# Create the bar plot
ggplot(bar_data, aes(x = Gene, y = Mean_Expression, fill = Tumor_Type)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  geom_errorbar(aes(ymin = Mean_Expression - SD, ymax = Mean_Expression + SD),
                position = position_dodge(0.9), width = 0.25) +
  theme_minimal() +
  labs(title = "RASSF Genes Expression in Primary vs Metastatic Melanoma",
       x = "RASSF Genes",
       y = "Mean TPM Expression ± SD",
       fill = "Tumor Type") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  scale_fill_manual(values = c("TP" = "blue", "TM" = "red"),
                    labels = c("TP" = "Primary", "TM" = "Metastatic"))

# F. Save final results
results_df <- data.frame(
  Gene = names(tumor_test_results),
  P_value = unlist(tumor_test_results),
  Adjusted_P_value = p.adjust(unlist(tumor_test_results), method = "BH"),
  Fold_Change = sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  }),
  Log2_Fold_Change = log2(sapply(names(tumor_test_results), function(gene) {
    mean(analysis_df[analysis_df$shortLetterCode == "TM", gene], na.rm = TRUE) / 
      mean(analysis_df[analysis_df$shortLetterCode == "TP", gene], na.rm = TRUE)
  }))
)

# Sort by significance
results_df <- results_df[order(results_df$P_value), ]

write.csv(results_df, "RASSF_gene_analysis_final_results.csv", row.names = FALSE)

print("MOST SIGNIFICANT FINDINGS:")
cat("\nTop RASSF genes associated with melanoma metastasis:\n")
for(i in 1:6) {
  gene <- results_df$Gene[i]
  p_val <- results_df$P_value[i]
  fold_change <- results_df$Log2_Fold_Change[i]
  direction <- ifelse(fold_change > 0, "UPREGULATED", "DOWNREGULATED")
  cat(sprintf("%s: p = %.2e, Log2FC = %.2f (%s in metastasis)\n", 
              gene, p_val, fold_change, direction))
}

cat("\nKey interpretation:\n")
cat("- RASSF4, RASSF5, and RASSF10 show extremely significant differential expression\n")
cat("- These genes are strongly associated with melanoma progression to metastasis\n")
cat("- This suggests important roles in cancer metastasis pathways\n")
cat("- Potential biomarkers for melanoma progression and therapeutic targets\n")




















# Final summary and recommendations
cat("\n🔬 RESEARCH IMPLICATIONS:\n")
cat("1. RASSF4 and RASSF5 are the most promising biomarkers for melanoma metastasis\n")
cat("2. RASSF10 downregulation may represent a tumor suppressor mechanism\n")
cat("3. The RASSF family shows coordinated but complex regulation in metastasis\n")
cat("4. These genes could serve as therapeutic targets for metastatic melanoma\n\n")

cat("📊 NEXT STEPS FOR YOUR RESEARCH:\n")
cat("1. Validate these findings in an independent melanoma cohort\n")
cat("2. Investigate the molecular mechanisms of RASSF4/5 in metastasis\n") 
cat("3. Explore RASSF10's potential tumor suppressor role\n")
cat("4. Examine protein levels via immunohistochemistry\n")
cat("5. Study functional roles using in vitro/in vivo models\n\n")

cat("💡 POTENTIAL CLINICAL APPLICATIONS:\n")
cat("• RASSF4/5 could be diagnostic biomarkers for metastatic risk\n")
cat("• RASSF10 might predict better prognosis when expressed\n")
cat("• Potential therapeutic targets for preventing metastasis\n")
