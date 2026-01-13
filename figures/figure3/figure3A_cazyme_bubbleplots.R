#!/usr/bin/env Rscript

# ------------------------------------------------------------
# Figure 3A – CAZyme distribution across microbial orders
# ------------------------------------------------------------

library(tidyverse)
library(readxl)
library(reshape2)
library(ggplot2)
library(viridis)

# ------------------------------------------------------------
# Function to generate CAZyme bubble plots
# ------------------------------------------------------------

plot_cazyme_bubble <- function(input_file) {
  
  data <- read_excel(input_file)
  
  long_df <- melt(
    data,
    id = c("orders", "Average_Genome_completion")
  )
  
  long_df$orders <- factor(long_df$orders, levels = unique(long_df$orders))
  
  ggplot(long_df, aes(x = orders, y = variable)) +
    geom_point(
      aes(size = value, color = Average_Genome_completion),
      alpha = 0.75
    ) +
    scale_size_continuous(
      limits = c(1, 47),
      range = c(4, 20),
      breaks = c(5, 15, 30, 47),
      name = "Normalized\nCAZyme abundance"
    ) +
    scale_color_viridis_c(option = "D", name = "Average genome\ncompleteness") +
    theme_minimal(base_size = 12) +
    theme(
      axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"),
      axis.text.y = element_text(face = "bold"),
      panel.grid.major = element_line(color = "grey95")
    ) +
    labs(x = "", y = "")
}

# ------------------------------------------------------------
# Input files (one per CAZyme family)
# ------------------------------------------------------------

plot_cazyme_bubble("Cazymes_order1.xlsx")   # GH / GT / CE
plot_cazyme_bubble("CBM_order1.xlsx")       # CBM
plot_cazyme_bubble("AA_order.xlsx")         # AA
