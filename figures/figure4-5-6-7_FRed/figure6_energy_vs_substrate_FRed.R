# ------------------------------------------------------------
# Figure 6 – Energy vs Substrate Functional Redundancy
# ------------------------------------------------------------

library(tidyverse)
library(readxl)

# ------------------------------------------------------------
# 1. Load POTENTIAL FRed data
# ------------------------------------------------------------

df <- read_excel("Po-energy-vs-substrate.xlsx")

df <- df %>%
  mutate(
    Bay      = factor(Bay, levels = c("CP","DE"),
                      labels = c("Chesapeake","Delaware")),
    Season   = factor(Season, levels = c("Spring","Summer")),
    Category = factor(catogory, levels = c("Energy","Substrate"))
  )

bay_colors <- c(
  "Chesapeake" = "#1f78b4",
  "Delaware"   = "#e31a1c"
)

# ------------------------------------------------------------
# 2. Plot POTENTIAL FRed (Figure 6A)
# ------------------------------------------------------------

p6A <- ggplot(
  df,
  aes(
    x = Q,
    y = Rstar,
    color = Bay,
    shape = Category
  )
) +
  geom_point(size = 6, alpha = 0.9) +
  facet_wrap(~ Season) +
  scale_color_manual(values = bay_colors, name = "Bay") +
  scale_shape_manual(
    values = c(Energy = 15, Substrate = 18),
    name = "Category"
  ) +
  labs(
    x = "Functional Diversity (Q)",
    y = "Potential Functional Redundancy (R*)"
  ) +
  theme_bw(base_size = 16) +
  theme(
    legend.position = "top",
    strip.text = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

print(p6A)

# ------------------------------------------------------------
# 3. Load EXPRESSED FRed data
# ------------------------------------------------------------

expr_df <- read_excel("expr_fred2_energy.xlsx")

expr_df <- expr_df %>%
  mutate(
    Bay      = factor(Bay, levels = c("CP","DE"),
                      labels = c("Chesapeake","Delaware")),
    Season   = factor(Season, levels = c("Spring","Summer")),
    Category = factor(catogory,
                      levels = c("Exp.Energy","Exp.Substrate"),
                      labels = c("Energy","Substrate"))
  )

# ------------------------------------------------------------
# 4. Plot EXPRESSED FRed (Figure 6B)
# ------------------------------------------------------------

p6B <- ggplot(
  expr_df,
  aes(
    x = Q.exp,
    y = Rstar.exp,
    color = Bay,
    shape = Category
  )
) +
  geom_point(size = 6, alpha = 0.9) +
  facet_wrap(~ Season) +
  scale_color_manual(values = bay_colors, name = "Bay") +
  scale_shape_manual(
    values = c(Energy = 15, Substrate = 18),
    name = "Category"
  ) +
  labs(
    x = "Functional Diversity (Q)",
    y = "Expressed Functional Redundancy (R*)"
  ) +
  theme_bw(base_size = 16) +
  theme(
    legend.position = "top",
    strip.text = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

print(p6B)

# ------------------------------------------------------------
# End of script
# ------------------------------------------------------------
