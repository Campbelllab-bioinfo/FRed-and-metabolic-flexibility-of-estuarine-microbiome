# Figure 7A – Potential CAZyme Functional Redundancy vs Functional Diversity

library(tidyverse)

# Load potential CAZyme FRed results
fred <- read.csv(
  "CAZyme_FRed_results.csv",
  header = TRUE,
  stringsAsFactors = FALSE
)

# Clean metadata
fred_plot <- fred %>%
  mutate(
    Bay = case_when(
      grepl("^CP", Sample, ignore.case = TRUE) ~ "Chesapeake",
      grepl("^DE", Sample, ignore.case = TRUE) ~ "Delaware",
      TRUE ~ NA_character_
    ),
    Bay = factor(Bay, levels = c("Chesapeake","Delaware")),
    Salinity = factor(Salinity, levels = c("Low","Medium","High")),
    Season = factor(Season, levels = c("Spring","Summer"))
  ) %>%
  filter(!is.na(Q), !is.na(Rstar), !is.na(N))

# Color & shape schemes
salinity_colors <- c(
  "Low" = "grey60",
  "Medium" = "black",
  "High" = "red"
)
bay_shapes <- c("Chesapeake" = 16, "Delaware" = 17)

# Plot
p7A <- ggplot(
  fred_plot,
  aes(
    x = Q,
    y = Rstar,
    size = N,
    color = Salinity,
    shape = Bay
  )
) +
  geom_point(alpha = 0.9) +
  facet_wrap(~ Season, ncol = 2) +
  scale_color_manual(values = salinity_colors, name = "Salinity") +
  scale_shape_manual(values = bay_shapes, name = "Bay") +
  scale_size_continuous(name = "Species richness", range = c(3, 9)) +
  labs(
    x = "Functional Diversity (Q)",
    y = "Potential Functional Redundancy (R*)"
  ) +
  theme_bw(base_size = 14) +
  theme(
    strip.background = element_rect(fill = "grey90"),
    strip.text = element_text(face = "bold"),
    legend.position = "right",
    panel.grid.minor = element_blank()
  )

print(p7A)

#--------------------------------------------------------------------------------
# Figure 7B – Expressed CAZyme Functional Redundancy vs Functional Diversity

library(tidyverse)

# Load expressed CAZyme FRed + metadata
expr_meta <- read.csv(
  "CAZyme_Expressed_FRed_Metadata.csv",
  header = TRUE,
  stringsAsFactors = FALSE
)

# Clean metadata
fred_plot <- expr_meta %>%
  mutate(
    Bay = case_when(
      grepl("^CP", Sample, ignore.case = TRUE) ~ "Chesapeake",
      grepl("^DE", Sample, ignore.case = TRUE) ~ "Delaware",
      TRUE ~ NA_character_
    ),
    Bay = factor(Bay, levels = c("Chesapeake","Delaware")),
    Salinity = factor(Salinity, levels = c("Low","Medium","High")),
    Season = factor(Season, levels = c("Spring","Summer"))
  ) %>%
  filter(!is.na(Rstar_expr.Q), !is.na(Rstar_expr), !is.na(Rstar_expr.N))

# Color & shape schemes
salinity_colors <- c(
  "Low" = "grey60",
  "Medium" = "black",
  "High" = "red"
)
bay_shapes <- c("Chesapeake" = 16, "Delaware" = 17)

# Plot
p7B <- ggplot(
  fred_plot,
  aes(
    x = Rstar_expr.Q,
    y = Rstar_expr,
    size = Rstar_expr.N,
    color = Salinity,
    shape = Bay
  )
) +
  geom_point(alpha = 0.9) +
  facet_wrap(~ Season, ncol = 2) +
  scale_color_manual(values = salinity_colors, name = "Salinity") +
  scale_shape_manual(values = bay_shapes, name = "Bay") +
  scale_size_continuous(name = "Expressed MAGs", range = c(3, 9)) +
  labs(
    x = "Functional Diversity (Q, expressed CAZymes)",
    y = "Expressed Functional Redundancy (R*)"
  ) +
  theme_bw(base_size = 14) +
  theme(
    strip.background = element_rect(fill = "grey90"),
    strip.text = element_text(face = "bold"),
    legend.position = "right",
    panel.grid.minor = element_blank()
  )

print(p7B)

