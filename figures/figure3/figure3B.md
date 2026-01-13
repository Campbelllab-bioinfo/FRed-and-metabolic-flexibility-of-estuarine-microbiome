# Figure 3B – Expression patterns of CAZyme genes

## Description

Figure 3B shows expression patterns of the top 50 most highly expressed CAZyme
genes across samples from the Chesapeake and Delaware Bays.

Columns represent individual CAZyme genes, grouped and color-coded by CAZyme
family (GH, GT, CE, AA, CBM), and rows represent samples. Expression values were
log₂-transformed and row-scaled to emphasize relative expression patterns.

Sample annotations above the heatmap indicate size fraction (free-living vs.
particle-attached), salinity, season, and bay.

---

## Data processing

- CAZyme transcript abundances were obtained from metatranscriptomic data.
- Expression values were log₂(x + 1)-transformed.
- The top 50 most highly expressed CAZyme genes were selected.
- Values were row-scaled prior to visualization.

---

## Visualization

- Heatmaps were generated in R using `ggplot2`
- Rows represent samples and columns represent CAZyme genes
- Colors indicate normalized expression levels

---

## Output

- **Figure 3B**: Heatmap of CAZyme gene expression across estuarine samples.

---

## Notes

Figures were exported from R and refined in Adobe Illustrator for publication.
No expression values or statistical results were altered during post-processing.
