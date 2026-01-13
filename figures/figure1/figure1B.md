# Figure 1B – Relative abundance heatmap of dominant MAGs

## Description

Figure 1B shows a heatmap of the relative abundances of the 100 most abundant
metagenome-assembled genomes (MAGs) across all samples from the Delaware and
Chesapeake Bay estuaries. MAGs were ranked by total abundance across samples,
log-transformed, and visualized to highlight dominant taxa and shared abundance
patterns across environments.

## Data processing

Genome abundance estimates were obtained from CoverM and formatted as a
MAG × sample abundance matrix. To focus on dominant community members:

- Total abundance was calculated for each MAG across all samples
- MAGs were ranked by total abundance
- The top 100 MAGs were retained for visualization
- Abundance values were log₁₀-transformed using log₁₀(x + 1)
- Values were row-scaled (z-score normalization) prior to plotting

## Heatmap generation

The heatmap was generated in R using the `pheatmap` package with the following
settings:

- Hierarchical clustering applied to both rows (MAGs) and columns (samples)
- Row-scaled abundances to emphasize relative patterns across samples
- Diverging color palette (RdBu) for visual contrast
- Cell borders removed to improve readability
- Font sizes and dendrogram spacing optimized for publication

## Output

- **Figure 1B**: Heatmap showing relative abundance patterns of the 100 most
  abundant MAGs across estuarine samples.

The row order from the clustered heatmap was exported to enable consistent
annotation and downstream analyses.

## Notes

- Raw abundance files and intermediate outputs are not included in this
  repository.

## Publication-ready figure refinement

The heatmap was exported from R and subsequently refined in Adobe Illustrator for
final figure preparation. Minor adjustments included font type and size
harmonization, label alignment, and spacing optimization to ensure visual clarity
and consistency with journal formatting requirements. **No data values or relative patterns were altered during post-processing.**
