# Figure 3A – Distribution of CAZymes across microbial orders

## Description

Figure 3A shows the most abundant carbohydrate-active enzymes (CAZymes) encoded
by metagenome-assembled genomes (MAGs from the Chesapeake and Delaware Bays),
summarized at the microbial order level.

CAZymes were classified into major functional families, including:

- GH: Glycoside Hydrolases
- GT: Glycosyl Transferases
- CE: Carbohydrate Esterases
- AA: Auxiliary Activities
- CBM: Carbohydrate-Binding Modules

Bubble size represents normalized CAZyme abundance, with values normalized by
the average genome completeness of MAGs within each order.

---

## Data processing

- CAZyme annotations were obtained from genome-resolved analyses.
- Gene counts were summarized at the order level.
- Abundances were normalized by average genome completeness per order.
- Separate bubble plots were generated for CAZyme families (GH/GT/CE/AA/CBM).

---

## Visualization

- Bubble plots were generated in R using `ggplot2`
- Bubble size corresponds to normalized CAZyme abundance
- Bubble color represents average genome completeness
- Orders are shown on the x-axis and CAZyme families on the y-axis

---

## Output

- **Figure 3A**: Community-level distribution of CAZyme families across microbial
  orders in estuarine microbiomes.

---

## Notes

Figures were exported from R and refined in Adobe Illustrator for final
publication-ready formatting. No data values were modified during post-processing.

- plot_cazyme_bubble("Cazymes_order1.xlsx") # GH / GT / CE showed in main text Figure 3A
- plot_cazyme_bubble("CBM_order1.xlsx") # CBM in supplemenatry information
- plot_cazyme_bubble("AA_order.xlsx") # AA in supplementray information
