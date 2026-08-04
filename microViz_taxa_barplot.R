# Libraries
library(qiime2R)
library(phyloseq)
library(tidyverse)
library(microViz)

# Load data as phyloseq object
physeq <- qza_to_phyloseq(features = "asv-table.qza",
                          tree = "rooted-tree.qza",
                          taxonomy = "taxonomy.qza",
                          metadata = "metadata.tsv")

# microViz
# This program requires removal of NAs
# It doesn't like "uncultured" name, so this will fix that too
physeq_MV <- physeq %>% tax_fix(unknowns = c("uncultured"))

# Merge samples to have one bar for each treatment
physeq_merged <- phyloseq::merge_samples(physeq_MV, group = "Treatment")

# Vertical barplot
# In this example, there were 4 treatments
# TN = thermoneutral, PF = pair-fed group, CHS = chronic heat stress, AHS =
# acute heat stress
physeq_merged %>%
  comp_barplot(tax_level = "Genus",
               sample_order = c("TN", "PF", "CHS", "AHS"),
               n_taxa = 15) +
  labs(title = "A", x = "Treatment") +
  scale_y_continuous(labels = scales::percent) +
  theme(text = element_text(face = "bold"),
        axis.title = element_text(size = 16),
        axis.text = element_text(size = 15, color = "black"),
        axis.text.x = element_text(angle = 45, hjust = 1, margin = margin(-20, 0, 0, 0)),
        axis.ticks.x = element_blank(),
        legend.title = element_text(size = 16),
        legend.text = element_text(size = 15),
        plot.title = element_text(size = 22),
        strip.text = element_text(size = 17))

ggsave("microViz_taxa_barplot.png", width = 7, height = 7)