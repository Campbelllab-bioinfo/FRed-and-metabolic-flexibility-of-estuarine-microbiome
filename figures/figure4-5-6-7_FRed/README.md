# Figures 4–7: Functional Redundancy (FRed) Analyses

This directory contains data files, R scripts, and figure descriptions used to generate **Figures 4–7** for the _Estuarine Microbiome Functional Redundancy_ study, comparing **functional diversity (Q)** and **functional redundancy (R\*)** across bays, seasons, salinity gradients, metabolic categories, and CAZyme functions.

## 📊 Figure Overview

### **Figure 4 – Functional Redundancy vs Functional Diversity**

- Relationship between **functional diversity (Q)** and **functional redundancy (R\*)**
- Based on **potential (DNA-based) and expressed (RNA-based)** metrics
- Comparison across **Chesapeake and Delaware Bays** and **seasons**
- Script: `figure4_FRed_vs_diversity.R`
- Output: `Figure 4. FRed vs. Functional diversity-1.pdf`
- Description: `figure4.md`

### **Figure 5 – Seasonal and Salinity Patterns in Functional Redundancy**

- Distribution of **functional redundancy (R\*)** across **spring vs summer**
- Stratified by **salinity levels** and **bay**
- Script: `figure5_season_salinity_FRed.R`
- Output: `Figure 5.FRed across season and salinity.pdf`
- Description: `figure5.md`

### **Figure 6 – Energy vs Substrate Functional Redundancy**

- Comparison of **energy- and substrate-related traits**
- Panels show **spring vs summer**
- Separate plots for **potential** and **expressed** functional redundancy
- Script: `figure6_energy_vs_substrate_FRed.R`
- Output: `Figure 6. FRed of energy vs substrate.pdf`
- Description: `figure6.md`

### **Figure 7 – CAZyme Functional Redundancy**

- Functional redundancy of **carbohydrate-active enzymes (CAZymes)**
- Includes **potential (DNA-based)** and **expressed (RNA-based)** redundancy
- Examines environmental drivers and seasonal patterns
- Script: `figure7_cazyme_FRed.R`
- Output: `Figure 7.FRed of CAzymes.pdf`
- Description: `figure7.md`

## 📁 Data Files

- `fred_overall.xlsx` – Combined functional redundancy metrics
- `pot_Fred_and_exp_Fred.xlsx` – Potential vs expressed FRed summary
- `Po_energy_vs_substrate.xlsx` – Energy vs substrate potential FRed
- `expr_fred2_energy.xlsx` – Expressed (RNA-based) energy/substrate FRed
- `CAZyme_FRed_results.csv` – Potential CAZyme functional redundancy
- `CAZyme_Expressed_FRed_results.csv` – Expressed CAZyme functional redundancy

## 🛠 Requirements

All scripts are written in **R** and primarily rely on:

- `tidyverse`
- `ggplot2`
- `readxl`
- `dplyr`

Each script is designed to be run independently and generates a publication-ready figure.

## 📌 Notes

- Shapes typically distinguish **functional categories** (e.g., energy vs substrate)
- Colors represent **bay** (Chesapeake vs Delaware) or **salinity**, depending on the figure
- Axis scales may differ between panels to highlight biologically meaningful variation
