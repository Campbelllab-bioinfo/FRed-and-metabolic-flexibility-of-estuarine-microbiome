# Figure 1A – Phylogenomic taxonomy of estuarine MAGs

## Description

Figure 1A shows the phylogenomic placement and taxonomic classification of
metagenome-assembled genomes (MAGs) recovered from the Delaware and
Chesapeake Bay estuaries. Taxonomy was assigned using the Genome Taxonomy
Database Toolkit (GTDB-Tk), and the resulting phylogenetic tree was visualized
and annotated using iTOL.

This figure provides a genome-resolved overview of the taxonomic diversity
represented in the estuarine microbiomes analyzed in this study.

---

## Workflow summary

The phylogenomic tree was generated using the GTDB-Tk `de_novo_wf` pipeline,
which performs marker gene identification, alignment, tree construction, and
taxonomic classification in a single workflow.

### 1. GTDB-Tk execution

MAGs were classified using GTDB-Tk (release r214) with the following key
parameters:

- Bacterial marker gene set (bac120)
- Custom outgroup (`p__Chloroflexota`)
- GTDB reference genomes excluded to reduce tree size
- Custom taxonomy file applied to refine clade naming

Example command:

```bash
gtdbtk de_novo_wf \
  --genome_dir path/to/MAGs \
  --out_dir path/to/gtdbtk_output \
  --extension fa \
  --bacteria \
  --cpus 32 \
  --outgroup_taxon p__Chloroflexota \
  --skip_gtdb_refs \
  --custom_taxonomy_file custom_taxonomy_file.tsv
```

## Tree processing and visualization

The GTDB-Tk output tree (gtdbtk.bac120.decorated.tree) was converted into
iTOL-compatible formats using:

```bash
gtdbtk convert_to_itol \
  --input_tree gtdbtk.bac120.decorated.tree \
  --output_tree OUTPUT_TREE
```

### This produced:

OUTPUT_TREE.tree – phylogenetic tree (Newick format)

OUTPUT_TREE.metadata.tsv – taxonomy and metadata annotations

The tree was uploaded to iTOL (https://itol.embl.de/) for visualization.

More deatails on using GTDBtk and iToL is avilable in a blog maintained by first author of this paper:

https://jojyjohn28.github.io/blog/gtdbtk-tree-custom/

https://jojyjohn28.github.io/blog/wgs-day3-taxonomy-phylogeny/

## Publication-ready high-quality images

The phylogenetic tree was exported in SVG format and manually refined in Adobe Illustrator for final figure preparation. Post-processing included adjustment of font type, font size, line weights, and label positioning to ensure clarity, consistency, and compliance with journal figure requirements.
