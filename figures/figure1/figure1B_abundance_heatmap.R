# ------------------------------------------------------------
# Figure 1B – Relative abundance heatmap of dominant MAGs
# ------------------------------------------------------------

# Load required libraries
library(tidyverse)
library(pheatmap)
library(RColorBrewer)

# ------------------------------------------------------------
# Input data
# ------------------------------------------------------------

df <- read.csv(
  "path_to/coverm_formatted.csv",
  row.names = 1,
  check.names = FALSE
)

# ------------------------------------------------------------
# Select top 100 MAGs by total abundance
# ------------------------------------------------------------

# Calculate total abundance per MAG
df$TotalAbundance <- rowSums(df)

# Rank MAGs and keep top 100
top100_df <- df %>%
  arrange(desc(TotalAbundance)) %>%
  slice(1:100) %>%
  select(-TotalAbundance)

# ------------------------------------------------------------
# Log-transform abundance values
# ------------------------------------------------------------

# Log10(x + 1) transformation
top100_df_log10 <- top100_df %>%
  mutate(across(everything(), ~ log10(.x + 1)))

# ------------------------------------------------------------
# Heatmap visualization
# ------------------------------------------------------------

# Define color palette
my_palette <- colorRampPalette(
  rev(brewer.pal(n = 11, name = "RdBu"))
)(100)

# Generate heatmap
heatmap_res <- pheatmap(
  as.matrix(top100_df_log10),
  cluster_rows = TRUE,
  cluster_cols = TRUE,
  scale = "row",            # row-wise z-score normalization
  color = my_palette,
  border_color = NA,
  show_rownames = TRUE,
  show_colnames = TRUE,
  fontsize_row = 10,
  fontsize_col = 12,
  family = "Arial",
  treeheight_row = 70,
  treeheight_col = 70,
  cellwidth = 20,
  cellheight = 10
)

# ------------------------------------------------------------
# Export clustered row order
# ------------------------------------------------------------

row_order <- rownames(top100_df_log10)[heatmap_res$tree_row$order]


#----------------------------------------------------------------
# End 
