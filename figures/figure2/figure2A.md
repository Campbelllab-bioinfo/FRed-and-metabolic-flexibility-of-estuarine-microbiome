# Figure 2A – Community-level metabolic potential across microbial orders

## Description

Figure 2A illustrates the distribution of key metabolic marker genes across
microbial orders in the Delaware and Chesapeake Bay estuaries. Bubble size
represents normalized gene abundance for each metabolic marker within a given
order.

Gene abundances were normalized by the average genome completeness of MAGs
assigned to each order to account for differences in genome recovery.

---

## Data processing

- Metabolic marker genes were identified from metagenome-assembled genomes
  (MAGs) using curated marker gene sets.
- Gene counts were summarized at the microbial order level.
- Normalization was performed using the average genome completeness of MAGs
  within each order.
- The number of genomes contributing to each order was retained for contextual
  interpretation.

---

## Visualization

- Bubble plots were generated in R using `ggplot2`
- Bubble size corresponds to normalized gene abundance
- Bubble color represents the number of genomes contributing to each order
- Data are shown separately for the Delaware and Chesapeake Bays using faceting

---

## Output

- **Figure 2A**: Community-level metabolic potential across microbial orders in
  estuarine microbiomes.

---

## Notes

Figures were exported from R and refined in Adobe Illustrator to optimize font
consistency, spacing, and layout for publication. No data values were modified
during post-processing.
