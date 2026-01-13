# Figure 2 – Community-level metabolic potential and seasonal shifts

This directory contains data, scripts, and documentation used to generate **Figure 2**
of the manuscript _“Functional redundancy and metabolic flexibility of estuarine
microbiomes”_.

## Contents

- `figure2A.md`  
  Documentation describing the community-level metabolic potential of microbial
  orders in the Delaware and Chesapeake Bays.

- `figure2A_metabolic_potential_bubbleplot.R`  
  R script used to generate the bubble plot showing the distribution of key
  metabolic marker genes across microbial orders, with gene abundances normalized
  by genome completeness.

- `figure2B.md`  
  Documentation describing seasonal shifts in metabolic potential based on
  log₂ fold changes between spring and summer.

- `figure2B_seasonal_foldchange.R`  
  R script used to calculate seasonal log₂ fold changes of metabolic marker genes
  and perform Wilcoxon tests to assess statistical significance.

- `all-combined.xlsx`  
  Processed table summarizing metabolic marker gene counts and genome information
  used for Figure 2A.

- `MM_TPM.xlsx`  
  Transcript abundance table used for seasonal comparisons in Figure 2B.

- `Figure 2. Metabolic flexibility.pdf`  
  Final, publication-ready version of Figure 2.

## Notes

Figures were generated in R and refined in Adobe Illustrator to ensure consistent
fonts, spacing, and layout. No data values or statistical results were modified
during post-processing.
