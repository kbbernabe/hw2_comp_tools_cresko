# Set up libraries
library(tidyverse)
library(readr)

# Read dataset
dat <- read_tsv("data/Stickle_RNAseq.tsv")
View(dat)
str(dat)

# Reshape data to long format (one row per fish x gene)
dat_long <- dat |>
  pivot_longer(cols = starts_with("Gene"),
    names_to = "Gene",
    values_to = "Count")
str(dat_long)

# Choosing four genes with the most total count across all fish (ie. most highly expressed genes)
gene_totals <- dat_long |>
  group_by(Gene) |>
  summarise(total_counts = sum(Count)) |>
  arrange(desc(total_counts))
head(gene_totals)
