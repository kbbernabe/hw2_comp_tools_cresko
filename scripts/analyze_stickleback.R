# Set up libraries
library(tidyverse)
library(readr)
library(svglite)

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
# Results: Gene280, Gene74, Gene212, Gene64

# Per-group summary table with mean, median, sd of counts per genotype x microbiota group, for the four genes
top_genes <- c("Gene280", "Gene74", "Gene212", "Gene64")

group_summary <- dat_long |>
filter(Gene %in% top_genes) |>
  group_by(Gene, Genotype, Microbiota) |>
  summarise(mean_count = mean(Count),
    median_count = median(Count),
    sd_count = sd(Count),
    n_fish = n())

str(group_summary)
unique(group_summary$Gene)

# Write csv file to results/
write_csv(group_summary, "results/genes_top4_analysis.csv")

# Compute mean and variance of all 600 genes and save table to results/
all_genes_summary <- dat_long |>
  group_by(Gene) |>
  summarise(mean_count = mean(Count),
    var_count = var(Count))
str(all_genes_summary)

# Write csv file to results/
write_csv(all_genes_summary, "results/all_genes_analysis.csv")

# Plotting two figures
## Figure 1: violin plots
violin_top4 <- dat_long |>
  filter(Gene %in% top_genes) |>
  ggplot(aes(x = `Geno&Micro`, y = Count, col = `Geno&Micro`)) +
  geom_violin() +
  geom_jitter() +
  facet_wrap(~ Gene, scales = "free_y") +
  theme_bw()
violin_top4
ggsave("results/top4genes_summary.svg", violin_top4)
ggsave("results/top4genes_summary.png", violin_top4, dpi = 300)

## Figure 2: mean-variance of all 600 genes
meanvar_all <- ggplot(all_genes_summary, aes(x = mean_count, y = var_count)) +
  geom_point() +
  geom_abline(intercept = 0, slope = 1, col = "red") +
  scale_x_log10() +
  scale_y_log10() +
  theme_bw()
meanvar_all
ggsave("results/meanvarall_summary.svg", violin_top4)
ggsave("results/meanvarall_summary.png", violin_top4, dpi = 300)
