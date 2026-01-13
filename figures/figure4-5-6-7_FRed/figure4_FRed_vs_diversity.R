#!/usr/bin/env Rscript
# Figure 4 – Functional redundancy vs functional diversity

library(tidyverse)
library(openxlsx)

# Load data
df <- read.xlsx(
  "path/fred_overall.xlsx",
  sheet = 1
)

# Custom theme
theme_fred <- function() {
  theme_bw(base_size = 16) +
    theme(
      aspect.ratio = 1,
      panel.grid.minor = element_blank(),
      legend.position = "right"
    )
}

# A. Potential FRed vs diversity
p_A <- ggplot(
  df,
  aes(x = Q.pot, y = Rstar.pot,
      size = N.pot,
      color = SF,
      shape = Bay)
) +
  geom_point(alpha = 0.75) +
  scale_size(name = "Species richness", range = c(3, 9)) +
  scale_color_manual(values = c("blue", "black")) +
  labs(x = "Functional Diversity (Q)",
       y = "Potential Functional Redundancy (R*)") +
  theme_fred()

# B. Expressed FRed vs diversity
p_B <- ggplot(
  df,
  aes(x = Q.pot, y = Rstar.expr,
      size = N.expr,
      color = SF,
      shape = Bay)
) +
  geom_point(alpha = 0.75) +
  scale_size(name = "Expressing MAGs", range = c(3, 9)) +
  scale_color_manual(values = c("blue", "black")) +
  labs(x = "Functional Diversity (Q)",
       y = "Expressed Functional Redundancy (R*)") +
  theme_fred()

p_A
p_B
