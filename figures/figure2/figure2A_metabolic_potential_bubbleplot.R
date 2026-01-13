# ------------------------------------------------------------
# Figure 2A – Community-level metabolic potential (bubble plot)
# ------------------------------------------------------------

library(readxl)
library(tidyverse)
library(ggplot2)

# ------------------------------------------------------------
# Input data
# ------------------------------------------------------------

cpmm_combo <- read_excel(
  "path/all-combined.xlsx"
)

# Expected columns:
# Orders | Core | Bay | <order-level gene counts>

# ------------------------------------------------------------
# Reshape data
# ------------------------------------------------------------

cpmm_long <- cpmm_combo %>%
  pivot_longer(
    cols = -c(Orders, Core, Bay),
    names_to = "Order",
    values_to = "num_genes"
  ) %>%
  arrange(Core)

# Remove genome count rows
gene_data <- cpmm_long %>%
  filter(Orders != "Number_of_genomes")

genome_counts <- cpmm_long %>%
  filter(Orders == "Number_of_genomes") %>%
  select(Order, num_genes) %>%
  rename(num_genomes = num_genes)

# Join genome counts back
plot_data <- left_join(gene_data, genome_counts, by = "Order")

# ------------------------------------------------------------
# Plot
# ------------------------------------------------------------

ggplot(plot_data, aes(x = Order, y = Orders)) +
  geom_point(
    aes(size = num_genes, color = num_genomes),
    alpha = 0.75
  ) +
  scale_size_continuous(
    limits = c(1, 47),
    range = c(4, 20),
    breaks = c(5, 15, 30, 47),
    name = "Normalized\ngene abundance"
  ) +
  labs(
    x = "",
    y = "",
    color = "Number of\ngenomes"
  ) +
  facet_wrap(~ Bay) +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"),
    axis.text.y = element_text(face = "bold"),
    panel.grid = element_blank()
  )

# ------------------------------------------------------------
# End of script
# ------------------------------------------------------------
