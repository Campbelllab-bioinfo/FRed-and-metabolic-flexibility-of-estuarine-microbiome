# Figure 1 – Taxonomy and abundance of estuarine MAGs

This directory contains data, scripts, and documentation used to generate **Figure 1**
of the manuscript _“Functional redundancy and metabolic flexibility of estuarine
microbiomes”_.

## Contents

- `figure1A.md`  
  Documentation describing the phylogenomic reconstruction and taxonomic
  classification of bacterial and archaeal MAGs using GTDB-Tk and iTOL.

- `figure1B.md`  
  Documentation describing the normalized abundance heatmap of the top 100 most
  abundant MAGs across estuarine metagenomes.

- `figure1B_abundance_heatmap.R`  
  R script used to process CoverM output, select the top 100 MAGs by total abundance,
  apply log-transformation and row scaling, and generate the heatmap shown in
  Figure 1B.

- `coverm_formatted.csv`
  the final data file used for creating Figure1B

## Figure description

**Figure 1. Bacterial and archaeal MAGs from the Chesapeake and Delaware Bays.**  
(A) Phylogenetic tree of MAGs constructed using GTDB-Tk based on 120 conserved
single-copy marker genes for Bacteria and 122 for Archaea. Clade background colors
indicate taxonomic order, with numbers in parentheses representing the number of
MAGs per order. Branch colors distinguish Bacteria (black) and Archaea (red).  
(B) Normalized abundance heatmap of the top 100 MAGs across metagenomes, with
abundances estimated using CoverM.

## Notes

Final figures were exported from R and refined in Adobe Illustrator for publication,
including adjustments to fonts, spacing, and layout. **No data values were altered during post-processing.**
