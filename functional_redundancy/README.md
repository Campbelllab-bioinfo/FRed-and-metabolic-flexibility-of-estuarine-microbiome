# Functional Redundancy (FRed) Framework

This document describes the workflow used to compute **functional redundancy (FRed)** in estuarine microbial communities, contrasting **potential (DNA-based)** and **expressed (RNA-based)** traits using genome-resolved metagenomics and metatranscriptomics.

Functional redundancy was computed following the framework implemented in the R package **adiv**  
(https://besjournals.onlinelibrary.wiley.com/doi/10.1111/2041-210X.13430).

---

## Overview

Functional redundancy quantifies how many **ecologically similar genomes** contribute to the same function, accounting for both **functional trait similarity** and **genome abundance**.

Two components are required:

1. **Genome abundance across samples**
2. **Trait-based functional distance between genomes**

This framework was applied at two levels:

- **Potential functional redundancy** (DNA-based metabolic potential)
- **Expressed functional redundancy** (RNA-based realized activity)

---

## 1. Genome Abundance Estimation (CoverM)

Genome abundances were estimated by mapping metagenomic reads to MAGs using **CoverM**, producing a genome abundance table (samples × MAGs).

Typical workflow:

- Map quality-filtered metagenomic reads to MAG assemblies
- Compute coverage-based abundance estimates (e.g., TPM or RPKG)
- Generate a **MAG abundance matrix** for downstream analysis

This abundance table is used as the **weighting matrix** in FRed calculations.

---

## 2. Trait Table Construction (MAG × Trait)

### 2.1 Potential Traits (DNA-based)

A **trait presence/absence table** was generated from metabolic annotations (e.g., METABOLIC, DRAM, or curated KO/CAZyme sets).

- Rows: MAGs
- Columns: metabolic traits (e.g., energy metabolism, substrate utilization, CAZyme families)
- Values: binary (presence/absence) or normalized counts

This table represents the **functional potential** encoded in genomes.

---

### 2.2 Trait Distance Matrix

Functional distances between MAGs were computed from the trait table using an appropriate dissimilarity metric (e.g., Euclidean or Jaccard distance).

This produces a **MAG × MAG functional distance matrix**, which quantifies how similar genomes are in terms of metabolic traits.

---

## 3. Computing Potential Functional Redundancy

Potential FRed was computed using:

- **Genome abundance matrix** (from CoverM)
- **Trait-based distance matrix** (from DNA-based traits)

Using `adiv::uniqueness()`:

- **Q** = functional diversity
- **R\*** = functional redundancy
- **N** = number of contributing MAGs

This analysis captures how many genomically encoded traits are shared across abundant MAGs in each sample.

---

## 4. Expressed Functional Redundancy (RNA-based)

The goal of expressed FRed is to quantify redundancy **only among traits that are actively expressed**, rather than all predicted traits.

### Key Concept

Instead of computing distances from a static trait table, the distance matrix is derived from **sample-specific expressed traits**, inferred from metatranscriptomic read mapping.

---

## 5. Preparing a Functional Gene Catalogue

To enable mapping of transcripts to traits, a **functional gene catalogue** was constructed.

Each entry links:

- **MAG ID**
- **Trait ID**
- **Gene sequence encoding the trait**

Trait-associated gene sequences were extracted from metabolic annotation outputs (e.g., METABOLIC HMM collections or CAZyme annotations).

FASTA headers were modified to retain trait identifiers, enabling unambiguous assignment during mapping.

All trait gene sequences were concatenated into a single **trait catalogue FASTA**, filtered to include only high-quality MAGs used in abundance estimation.

---

## 6. Mapping Metatranscriptomes to Trait Catalogue

Metatranscriptomic reads were competitively mapped against the trait gene catalogue.

Typical steps:

1. Index trait catalogue FASTA (e.g., BWA)
2. Map each metatranscriptome to the catalogue
3. Filter low-quality or ambiguous mappings
4. Count reads per **MAG–trait–sample**

The result is a large table recording:
MAG_ID ~ trait_ID ~ expression_count ~ sample_ID

Only expressed traits (non-zero counts) are retained.

---

## 7. Expressed Trait Matrix Construction

From mapping results:

- A **sample × MAG expressed-trait matrix** is built
- Traits not expressed in a given sample are excluded
- Data are converted to **presence/absence** or weighted expression

This matrix represents the **realized functional space** per sample.

---

## 8. Computing Expressed Functional Redundancy

Expressed FRed is computed using:

- **Genome abundance matrix** (DNA-based MAG abundance)
- **Distance matrix derived from expressed traits only**

This ensures that redundancy reflects **active metabolic functions**, not dormant genomic potential.

Outputs include:

- Expressed functional diversity (Q)
- Expressed functional redundancy (R\*)
- Number of expressing MAGs (N)

---

## 9. Downstream Analyses

Both potential and expressed FRed metrics were analyzed across:

- Bays (e.g., Chesapeake vs Delaware)
- Seasons (Spring vs Summer)
- Salinity gradients
- Metabolic categories (energy vs substrate)
- Functional groups (e.g., CAZyme families)

Statistical analyses included:

- Kruskal–Wallis tests
- Wilcoxon tests
- Correlation with environmental variables
- Linear models where appropriate

---

## Summary

This framework allows direct comparison between:

- **What microbial communities can do** (potential FRed)
- **What they are actively doing** (expressed FRed)

By integrating genome abundance, metabolic traits, and transcriptomic activity, functional redundancy provides a mechanistic view of **microbial ecosystem resilience and metabolic flexibility** in estuarine environments.

---

## References

- Ricotta et al., 2020. _Measuring functional redundancy_  
  Methods in Ecology and Evolution
- Paoli et al., 2022. _Marine microbial genome atlas_  
  Nature
- Zhou et al., 2021. _METABOLIC: metabolic profiling tool_  
  Microbiome

Detailed step by step instruction for Expressed Functional Redundancy in : https://github.com/pjmramond/expressed_fred
