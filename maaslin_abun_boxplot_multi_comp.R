#-------------------------------------------------------------------------------
# MaAsLin results boxplot
# To support experiment by University of Maryland testing effect of diets on 
# 2-day-old chicks
# Pairwise comparison involving 6 treatment groups
# Compact letter display to indicate groups significantly different to others
#-------------------------------------------------------------------------------

# Libraries
library(tidyverse)
library(ggbreak)
library(ggsignif)

# List of groups for reorder
group_list <- c('Delayed Feed', 'Fully Fed', 'SP Complete', 'SP Dextrin', 'SP Casein', 'SP Oil')

# Color scale for Treatment plots
treatment_scale = c("#B00620", "#377EB8", "#22A884", # DF, FF, SP_C 
                    "purple", "orange", "#FDE725") # SP_D, SP_CA, SP_Oil

# Load data
relab_data <- read.csv(file = "genus_table.tsv", header = TRUE, sep = '\t')

# Reorder Treatment
relab_data$Treatment <- factor(relab_data$Treatment, levels = group_list)

# Data frame for positioning of compact letter display
clos_df <- data.frame(Group = group_list,
                      Letter = c("ac", "a", "b", "bc", "d", "b"),
                      y_pos = c(1, 0.93, 0.09, 0.23, 0.04, 0.13))

# Make the plot
ggplot(relab_data, aes(x = Treatment, y = Clostridium, 
                       fill = Treatment)) +
  stat_boxplot(geom = "errorbar") +
  geom_boxplot(outlier.shape = NA) +
  geom_jitter(position = position_jitterdodge(), alpha = 0.6, shape = 21) +
  theme_classic() +
  theme(text = element_text(face = "bold"),
        plot.title = element_text(hjust = 0.5, face = "italic"),
        axis.text = element_text(color = "black"),
        axis.text.x = element_text(angle = 45, hjust = 1),
        legend.position = "none") +
  labs(x = "Treatment", y = "Relative abundance", title = "Clostridium") +
  geom_text(data = clos_df, aes(x = Group, y = y_pos, label = Letter), 
            size = 5, vjust = -0.01, inherit.aes = FALSE)

ggsave("maaslin_abun_boxplot_multi_comp.png", width = 4, height = 4)