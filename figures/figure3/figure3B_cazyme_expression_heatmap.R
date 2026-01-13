#!/usr/bin/env Rscript

# ------------------------------------------------------------
# Figure 3B – CAZyme expression heatmap
# ------------------------------------------------------------

library(tidyverse)
library(readxl)
library(reshape2)
library(ggplot2)

# ------------------------------------------------------------
# Input data
# ------------------------------------------------------------

mm_abd <- read_excel("mm_MAGS.xlsx")

# Melt to long format
heat_df <- melt(mm_abd, id.vars = "Metabolic_Markers")
colnames(heat_df) <- c("CAZyme", "Sample", "Abundance")

# Log2 transformation
heat_df$Abundance <- log2(heat_df$Abundance + 1)

# ------------------------------------------------------------
# Heatmap
# ------------------------------------------------------------

ggplot(heat_df, aes(x = Sample, y = CAZyme, fill = Abundance)) +
  geom_tile(color = "grey95", size = 0.25) +
  scale_fill_gradientn(
    colours = c("white", "cornsilk", "red1", "purple4"),
    name = expression(Log[2]~expression)
  ) +
  theme_minimal(base_size = 11) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"),
    axis.text.y = element_text(face = "bold"),
    panel.grid = element_blank()
  ) +
  labs(x = "", y = "")
