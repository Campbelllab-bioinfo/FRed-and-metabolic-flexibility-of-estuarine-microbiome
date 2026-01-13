################################################################################
# Functional Redundancy Analysis
# Potential (DNA-based) and Expressed (RNA-based)
################################################################################

## ---- Libraries ----
library(tidyverse)
library(openxlsx)
library(reshape2)
library(vegan)
library(adiv)
library(parallelDist)

################################################################################
# 1. Load metadata and abundance data
################################################################################

metadata <- read.csv(
  "path/metadata.csv",
  sep = ";", header = TRUE
)

metadata$SF <- factor(
  metadata$SF,
  levels = c("0.2", "0.8"),
  labels = c("Free-Living", "Particle-Attached")
)

# MAG abundance (CoverM)
rpkg <- read.csv(
  "path/coverm_formatted.csv",
  sep = ";", row.names = 1
)

rownames(rpkg) <- gsub("-", ".", rownames(rpkg))

################################################################################
# 2. Trait table (METABOLIC) → Potential traits
################################################################################

traits_raw <- read.xlsx(
  "path/METABOLIC_result.xlsx",
  sheet = 1
)

traits_long <- traits_raw %>%
  separate_longer_delim(Hmm.file, delim = ", ")

trait_ids <- make.unique(gsub(".hmm", "", traits_long$Hmm.file))

traits_mat <- traits_long %>%
  select(ends_with(".Hit.numbers")) %>%
  as.matrix()

colnames(traits_mat) <- gsub(".Hit.numbers", "", colnames(traits_mat))
rownames(traits_mat) <- trait_ids

traits_mat <- t(traits_mat)
traits_mat <- traits_mat[rownames(traits_mat) %in% rownames(rpkg), ]

traits_pa <- decostand(traits_mat, method = "pa")
traits_pa <- traits_pa[, colSums(traits_pa) > 0]

trait_dist <- parDist(traits_pa, method = "euclidean")

################################################################################
# 3. Potential Functional Redundancy
################################################################################

pot_fred <- adiv::uniqueness(
  comm = t(rpkg),
  dis = trait_dist,
  abundance = TRUE
)$red %>%
  rownames_to_column("sample") %>%
  left_join(metadata, by = "sample")

write.csv(
  pot_fred,
  "potential_functional_redundancy.csv",
  row.names = FALSE
)

################################################################################
# 4. Expressed Functional Redundancy (generic function)
################################################################################

compute_expressed_fred <- function(expr_file, rpkg, metadata, sheet = 1) {
  
  expr <- read.xlsx(expr_file, sheet = sheet)
  expr <- expr[, -grep("RNA2", colnames(expr))]
  
  expr$MAG <- gsub("\\_NODE.*", "", expr$Gene.ID)
  expr$MAG <- gsub("-", ".", expr$MAG)
  
  mexpr <- melt(
    expr[, c(grep("bam|MAG|KOS", colnames(expr)))],
    id.vars = c("MAG", "KOS")
  )
  
  mexpr$sample <- gsub("_RNA.*|R1.tr50_", "", mexpr$variable)
  mexpr <- mexpr[mexpr$value > 0, ]
  
  lsp <- list()
  for (s in unique(mexpr$sample)) {
    mat <- dcast(
      MAG ~ KOS,
      data = mexpr[mexpr$sample == s, ],
      value.var = "value",
      fun.aggregate = sum,
      fill = 0
    )
    rownames(mat) <- mat$MAG
    lsp[[s]] <- decostand(mat[, -1], method = "pa")
  }
  
  colnames(rpkg) <- gsub("classified_|Bay|.bac.ar|_DNA|_", "", colnames(rpkg))
  names(lsp) <- gsub("_", "", names(lsp))
  
  expr_fred <- NULL
  
  for (s in colnames(rpkg)) {
    if (!s %in% names(lsp)) next
    
    rpsp <- rpkg[, s, drop = FALSE]
    mags <- rownames(rpsp)[rowSums(rpsp) > 0]
    
    tpm <- lsp[[s]]
    tpm <- tpm[rownames(tpm) %in% mags, , drop = FALSE]
    tpm <- tpm[, colSums(tpm) > 0, drop = FALSE]
    
    if (nrow(tpm) < 2) next
    
    dist <- parDist(tpm, method = "euclidean")
    
    uni <- adiv::uniqueness(
      comm = t(rpsp[rownames(tpm), , drop = FALSE]),
      dis = dist,
      abundance = TRUE
    )$red
    
    expr_fred <- rbind(expr_fred, uni)
  }
  
  expr_fred %>%
    rownames_to_column("sample") %>%
    left_join(metadata, by = "sample")
}

expr_fred <- compute_expressed_fred(
  expr_file = "path/tpm.xlsx",
  rpkg = rpkg,
  metadata = metadata
)

write.csv(
  expr_fred,
  "expressed_functional_redundancy.csv",
  row.names = FALSE
)

################################################################################
# 5. Correlation analysis (NO plotting)
################################################################################

get_cor_table <- function(df, response, vars, group_var = NULL) {
  
  res <- data.frame()
  
  if (!is.null(group_var)) {
    for (g in unique(df[[group_var]])) {
      sub <- df[df[[group_var]] == g, ]
      for (v in vars) {
        ct <- cor.test(sub[[response]], sub[[v]], method = "pearson")
        res <- rbind(
          res,
          data.frame(
            group = g,
            variable = v,
            R2 = ct$estimate^2,
            p.value = ct$p.value
          )
        )
      }
    }
  } else {
    for (v in vars) {
      ct <- cor.test(df[[response]], df[[v]], method = "pearson")
      res <- rbind(
        res,
        data.frame(
          variable = v,
          R2 = ct$estimate^2,
          p.value = ct$p.value
        )
      )
    }
  }
  
  res
}

env_vars <- c(
  "Temperature", "Salinity", "Depth", "nCells",
  "ChlA", "Nitrate", "Ammonium", "Phosphate", "Silicate"
)

cor_pot <- get_cor_table(pot_fred, "Rstar", env_vars, group_var = "SF")
cor_expr <- get_cor_table(expr_fred, "Rstar", env_vars, group_var = "SF")

write.csv(cor_pot, "correlation_potential_fred.csv", row.names = FALSE)
write.csv(cor_expr, "correlation_expressed_fred.csv", row.names = FALSE)

################################################################################
# 6. Linear regression models
################################################################################

# Potential FRed
lm_pot <- lm(Rstar ~ Bay + SF + Season + Salinity, data = pot_fred)
summary(lm_pot)
anova(lm_pot)

# Expressed FRed
lm_expr <- lm(Rstar ~ Bay + SF + Season + Salinity, data = expr_fred)
summary(lm_expr)
anova(lm_expr)

################################################################################
# End of script
################################################################################
