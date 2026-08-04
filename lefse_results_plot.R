# Load ggplot2
library(ggplot2)

# Load lefse results 
lefse_results <- read.csv("lefse_results_control_v_infected.csv", header = TRUE)

# LEfSe plot in ggplot2 - Treatment
ggplot(lefse_results, aes(x = Effect_size, 
                          y = reorder(Taxa, Effect_size), 
                          fill = Treatment)) +
  geom_bar(stat = "identity") +
  labs(x = "LDA Effect Size (log 10)", y = "Taxon") +
  scale_fill_manual(values = c("#006400", "#B22222")) +
  theme_classic(base_size = 18) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black"),
        legend.title = element_blank(),
        legend.position = "top",
        legend.margin = margin(0))

ggsave("lefse_results_plot.png", width = 9, height = 8)