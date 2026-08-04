#-------------------------------------------------------------------------------
# Interaction plot using MaAsLin3 model fits in emmeans package
# Use where interaction results are important for interpretation,
# e.g. High/Low Growth * Male/Female in our case
#
# Thank you to USDA-ARS NEA Statistician Nora Bello for her feedback on 
# visualizing results from linear mixed models.
#-------------------------------------------------------------------------------

# Load libraries
library(emmeans)
library(ggplot2)

# When running MaAsLin3, set save_models = TRUE.
# Load the models_linear.rds into R to access the estimated means.
linear_models <- readRDS("models_linear.rds")

# Run emmeans on a feature (e.g. a bacterial species from Kraken2 data, or a 
# MetaCyc pathway from HUMAnN data) that had a significant interaction in 
# MaAsLin by inputting the linear_models object.
# You can then run a pairwise comparison specifying the metadata variables that
# were used as the interaction in MaAsLin. For us, this was PerfGroup:Sex.
# Note: The reason there are two pathways combined here is because they were 
# highly correlated in abundance and clustered to one feature.
ARGSYN <- emmeans(linear_models$`ARGSYN-PWY&ARGSYNBSUB-PWY: L-arginine biosynthesis I & II`, 
                  pairwise ~ PerfGroup:Sex)

# emmeans interaction plot with ggplot2 customization
# First, I setup a theme with some customization for text sizing and more. When
# making multiple plots, using a variable for this saves some space and lets you
# reuse the theme.
theme_interaction <- theme(text = element_text(face = "bold"),
                           plot.title = element_text(family = "sans", size = 12),
                           axis.title.x = element_blank(),
                           axis.title.y = element_blank(),
                           axis.text.x = element_text(color = "black", size = 12),
                           legend.title = element_text(size = 16),
                           legend.text = element_text(size = 15))

# Run emmip
# Load the emmeans result saved above and specify the interaction
# CIs = TRUE shows confidence intervals
# I used annotate() to label the figure with the MaAsLin q-value result.
emmip(ARGSYN, PerfGroup ~ Sex, CIs = TRUE) +
  labs(title = "ARGSYN-PWY & ARGSYNBSUB-PWY: L-arginine\nbiosynthesis I & II",
       y = "Estimated means (log2 rel. abun.)") +
  annotate("text", x = 1.5, y = Inf, label = "q = 0.008", 
           hjust = 0.5, vjust = 1.5) +
  theme_interaction