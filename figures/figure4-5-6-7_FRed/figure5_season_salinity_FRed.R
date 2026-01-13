# Figure 5 – Potential and expressed FRed across seasons and salinity

library(tidyverse)
library(readxl)

df <- read_excel("pot_Fred_and_exp_Fred.xlsx")

pd <- position_dodge(width = 0.8)

sig_letters <- tibble(
  Season = factor(c("Spring","Spring","Summer","Summer"),
                  levels = c("Spring","Summer")),
  Type   = factor(c("Potential","Expressed","Potential","Expressed"),
                  levels = c("Potential","Expressed")),
  label  = c("a","c","b","c"),
  y_pos  = 1.02
)

ggplot(df, aes(x = Type, y = FRed, fill = Bay)) +
  geom_boxplot(
    width = 0.55,
    color = "black",
    outlier.shape = NA,
    position = pd
  ) +
  geom_point(
    aes(color = Salinity),
    size = 4,
    alpha = 0.9,
    position = position_jitterdodge(
      jitter.width = 0.1,
      dodge.width = 0.8
    )
  ) +
  geom_text(
    data = sig_letters,
    aes(x = Type, y = y_pos, label = label),
    inherit.aes = FALSE,
    size = 6,
    fontface = "bold"
  ) +
  scale_fill_manual(values = c(
    "Chesapeake" = "#f3c892",
    "Delaware"   = "#7ba7ff"
  )) +
  scale_color_manual(values = c(
    "High" = "#2ca02c",
    "Medium" = "purple4",
    "Low" = "blue"
  )) +
  facet_wrap(~ Season) +
  coord_cartesian(ylim = c(0.6, 1.05)) +
  labs(y = "Functional Redundancy (R*)", x = "") +
  theme_bw(base_size = 16)
