# ------------------------------------------------------------
# Figure 2B – Seasonal log2 fold changes of metabolic markers
# ------------------------------------------------------------

library(readxl)
library(tidyverse)
library(ggplot2)

# ------------------------------------------------------------
# Input data
# ------------------------------------------------------------

data <- read_excel("path_to/MM_TPM.xlsx")

# Assumes:
# gene | sample columns
# Sample names encode season and bay

# ------------------------------------------------------------
# Reshape to long format
# ------------------------------------------------------------

data_long <- data %>%
  pivot_longer(
    cols = -gene,
    names_to = "Sample",
    values_to = "TPM"
  )

# ------------------------------------------------------------
# Add metadata (example parsing – adapt if needed)
# ------------------------------------------------------------

data_long <- data_long %>%
  mutate(
    Season = ifelse(grepl("Spring", Sample), "Spring", "Summer"),
    Bay = ifelse(grepl("^CP", Sample), "Chesapeake", "Delaware"),
    logTPM = log10(TPM + 1)
  )

# ------------------------------------------------------------
# Calculate seasonal means and log2 fold change
# ------------------------------------------------------------

seasonal_means <- data_long %>%
  group_by(Bay, gene, Season) %>%
  summarise(mean_logTPM = mean(logTPM), .groups = "drop") %>%
  pivot_wider(names_from = Season, values_from = mean_logTPM) %>%
  mutate(log2FC = Spring - Summer)

# ------------------------------------------------------------
# Wilcoxon tests
# ------------------------------------------------------------

stats <- data_long %>%
  group_by(Bay, gene) %>%
  summarise(
    p_value = wilcox.test(logTPM ~ Season)$p.value,
    .groups = "drop"
  ) %>%
  mutate(
    sig = case_when(
      p_value < 0.01 ~ "**",
      p_value < 0.05 ~ "*",
      TRUE ~ ""
    )
  )

plot_data <- left_join(seasonal_means, stats, by = c("Bay", "gene"))

# ------------------------------------------------------------
# Plot
# ------------------------------------------------------------

ggplot(plot_data, aes(x = gene, y = log2FC)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = sig), vjust = -0.5) +
  facet_wrap(~ Bay, scales = "free_x") +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"),
    panel.grid = element_blank()
  ) +
  labs(
    x = "",
    y = expression(Log[2]~fold~change~(Spring-Summer))
  )

# ------------------------------------------------------------
# End of script
# ------------------------------------------------------------
