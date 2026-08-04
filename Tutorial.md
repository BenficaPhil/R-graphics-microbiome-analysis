# Tutorial for alpha and beta diversity figures in R
This tutorial was written for USDA-ARS ABBL to support amplicon sequencing projects performing typical QIIME 2 alpha and beta diversity analyses. Since the default plots produced by QIIME 2 are not the best looking for publications, I recommend using ggplot2 in R to produce publication-ready figures.

The tutorial is written in a step-by-step fashion, starting with simpler, easier plots and adding further customization to improve their look. Understanding the customizable parameters is very useful for making plots look exactly the way you want.

## Install R and RStudio
If you haven't installed R yet, it can be downloaded from one of these mirrors: https://cran.r-project.org/mirrors.html

RStudio is recommended to run R in a visual interface and can be downloaded here for free:  
https://www.rstudio.com/products/rstudio/download/

## Tidyverse library - ggplot2 and dplyr

Tidyverse is a suite of multiple packages and includes two important ones for making figures. ggplot2 handles plot creation, while dplyr will be used on some occasions for manipulating data within R so the data can be displayed with ggplot2.
```
install.packages("tidyverse")

library(tidyverse)
```

## Grabbing data from QIIME 2 for use in R
After producing alpha and beta diversity results in QIIME 2, it is possible to download the raw data.

In this example, I have Shannon diversity results (from qiime diversity alpha-group-significance) comparing luminal and mucosal microbiota. At https://view.qiime2.org, I would view the Shannon results and click on “Download raw data as TSV”. The file is saved as metadata.tsv. I recommend changing the name to remember which diversity metric is contained, e.g. shannon.tsv.

## Alpha diversity basic boxplot

### Simplest boxplot
The Shannon diversity data is loaded in RStudio. We have a tsv instead of a csv, so sep = '\t' is used.

Below is the simplest figure comparing 2 groups. x = Microbiota is the data column specifying luminal (CeC - cecal contents) or mucosal (CeS - cecal epithelial scrapings) microbiota, y = shannon_entropy grabs the Shannon data, and fill = Microbiota fills each box in the plot with a different color.

```
shannon <- read.csv(file = "shannon.tsv", sep = '\t', header = TRUE)

ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  geom_boxplot()
```
<p align="center">
  <img src="images/tutorial_1_alpha_div_boxplot.png" alt="Simplest alpha diversity boxplot">
</p>

### Customizing the boxplot

### Labels
Adding labs() allows customization of labels. I plan to have three plots to be A, B, and C of a figure, so I add title = “A”, and I want my x-axis and y-axis to be named Microbiota and Shannon entropy respectively.
```
ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  labs(title = "A", x = "Microbiota", y = "Shannon entropy") +
  geom_boxplot()
```
<p align="center">
  <img src="images/tutorial_2_alpha_div_boxplot.png" alt="Alpha diversity boxplot with labels">
</p>

### Theme and font
If you prefer a classic background over R’s gray background, then you can add theme_classic().

Other themes are also available here: https://ggplot2.tidyverse.org/reference/ggtheme.html

Setting a base_size within theme_classic is an easy way to enlarge the text and make the figure readable when it may be shrunk to fit inside a publication. The exact number depends on the needs of your figure and may take some trial and error.

Further settings can be added within theme(). For example, to make all text bold, I added text = element_text(face = “bold”). I wanted to make sure axis text was black instead of gray, so I added axis.text = element_text(color = “black”).

```
ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  labs(title = "A", x = "Microbiota", y = "Shannon entropy") +
  theme_classic(base_size = 22) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black")) +
  geom_boxplot()
```
<p align="center">
  <img src="images/tutorial_3_alpha_div_boxplot.png" alt="Alpha diversity boxplot with theme and font">
</p>

### Boxplot colors

scale_fill_manual() allows for specific colors to be set. A list of values is input with values = c().
```
ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  labs(title = "A", x = "Microbiota", y = "Shannon entropy") +
  theme_classic(base_size = 22) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black")) +
  scale_fill_manual(values = c("skyblue", "goldenrod2")) +
  geom_boxplot()
```
<p align="center">
  <img src="images/tutorial_4_alpha_div_boxplot.png" alt="Alpha diversity boxplot with custom colors">
</p>

Look up resources such as the R color cheat sheet for options in choosing colors: https://www.nceas.ucsb.edu/sites/default/files/2020-04/colorPaletteCheatsheet.pdf

Alternatively, there are ways to automatically set colors if you don’t need to set them manually: http://www.sthda.com/english/wiki/ggplot2-colors-how-to-change-colors-automatically-and-manually

### Error bars
Error bars are typically desired in boxplots and can be added with stat_boxplot(geom = “errorbar”). The width of the whiskers can be adjusted.

```
ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  labs(title = "A", x = "Microbiota", y = "Shannon entropy") +
  theme_classic(base_size = 22) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black")) +
  scale_fill_manual(values = c("skyblue", "goldenrod2")) +
  stat_boxplot(geom = "errorbar", width = 0.4) +
  geom_boxplot()
```
<p align="center">
  <img src="images/tutorial_5_alpha_div_boxplot.png" alt="Alpha diversity boxplot with error bars">
</p>

### Significance indicators
Install the ggpubr package, which has extra functions for ggplot2. stat_compare_means() can add stars (or NS) for significance.

If you want ggpubr to draw a line showing which two groups are being compared, make a variable for your comparison and include the two groups in the list. I called this variable below with comparisons = my_comparisons.

label.y and size can be used to control where on the y axis the significance label appears and how large the label is, respectively.

expand_limits may be necessary to adjust the maximum of the y-axis and ensure the significance symbol is actually inside the plot. Some trial and error is often needed to get the perfect spacing here.

```
install.packages("ggpubr")

library(ggpubr)

my_comparisons = list( c("CeC", "CeS") )

ggplot(shannon, aes(x = Microbiota, 
                    y = shannon_entropy, 
                    fill = Microbiota)) +
  labs(title = "A", x = "Microbiota", y = "Shannon entropy") +
  theme_classic(base_size = 22) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black")) +
  scale_fill_manual(values = c("skyblue", "goldenrod2")) +
  stat_boxplot(geom = "errorbar", width = 0.4) +
  geom_boxplot(show.legend = FALSE) +
  stat_compare_means(comparisons = my_comparisons, label = "p.signif", label.y = c(6.5), size = 8) +
  expand_limits(y = 7.1)
```
<p align="center">
  <img src="images/tutorial_6_alpha_div_boxplot.png" alt="Alpha diversity boxplot with significance indicator">
</p>

### Saving a figure to your computer
ggsave will save a high resolution file of the figure. The width and height are based on inches. Some trial and error may be needed with the dimensions as some figures may need a lot of width and/or height to display all the components properly.

Alternatively, RStudio’s Export function can be used and it will automatically set up a size (in pixels) that should look good.

```
ggsave("Shannon_Microbiota.png", width = 5, height = 5)
```

## Alpha diversity multiple comparisons boxplot
Instead of comparing only two groups, this boxplot will compare control and infected treatments at multiple time points. This time I am looking at the Observed Features (aka ASVs) alpha diversity metric.

### Reordering groups
I needed a specific ordering to compare control and infected groups from the same day. The factor option will allow us to set the desired order.

The name of each group should exactly match the names present in the imported file (edit the names in Excel or R first).

```
observed_features <- read.csv(file = "observed_features.tsv", sep = '\t', header = TRUE)

observed_features$Group <- factor(observed_features$Group, 
                                  levels = c('Control, day 0', 
                                             'Control, day 3', 'Infected, day 3',
                                             'Control, day 5', 'Infected, day 5',
                                             'Control, day 7', 'Infected, day 7',
                                             'Control, day 10', 'Infected, day 10',
                                             'Control, day 14', 'Infected, day 14'))
```

### Color scale
I want to apply a color scheme to the reordered groups above. For each day from 3-14, I set a green color for the control and a red color for the infected group.
```
group_scale = c("#F0D87B",            #Control, day 0
                "#BAD7C0", "#FFC2C4", #day 3
                "#79B686", "#FC848A", #day 5
                "#25944A", "#EB3A48", #day 7
                "#006E26", "#B00620", #day 10
                "#004616", "#69000C") #day 14
```

### Setting up comparisons
With multiple groups, it's likely you'll have specific significant comparisons you'll want to highlight.

I knew day 7 and day 14 had significant results, so I wanted to compare only those days for observed features. This can be done by listing each comparison within c().

```
of_comparisons <- list( c("Control, day 7", "Infected, day 7"),
                        c("Control, day 14", "Infected, day 14"))
```

### Making the figure
This is similar to the simple figure, but now we’re taking advantage of the group_scale (in scale_fill_manual) and of_comparisons variables set up above.

Some additional settings I altered:
* theme_bw -> this figure has more data, so I chose theme_bw, which has a grid to help show the x and y axes. It seemed more appropriate than theme_classic.
* axis.text.x -> the x axis labels are now at a 45 degree angle for readability
* plot.title -> slightly larger size for the title
* show.legend = FALSE inside geom_boxplot() -> the legend was redundant with the x-axis labels, so I hid the legend

```
ggplot(observed_features, aes(x = Group, 
                              y = observed_features, 
                              fill = Group)) +
  theme_bw(base_size = 20) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black"),
        axis.text.x = element_text(angle = 45, hjust = 1),
        plot.title = element_text(size = 22)) +
  labs(title = "A", x = "Group (Treatment + Day)", y = "Observed Features") +
  scale_fill_manual(values = group_scale) +
  stat_boxplot(geom = "errorbar", width = 0.4) +
  geom_boxplot(show.legend = FALSE) +
  stat_compare_means(comparisons = of_comparisons, label = "p.signif", label.y = c(230), size = 8) +
  expand_limits(y = 250)

ggsave("Observed_Features_Group.png", width = 10, height = 7)
```
<p align="center">
  <img src="images/tutorial_7_alpha_div_boxplot.png" alt="Alpha diversity boxplot with significance indicators for multiple comparisons">
</p>

## Beta diversity simple PCoA 

### Using QIIME2R to import results
Install the package QIIME2R, which can be used to import QZA files into R.

```
if (!requireNamespace("devtools", quietly = TRUE)){install.packages("devtools")}
devtools::install_github("jbisanz/qiime2R")

library(qiime2R)
```

When QIIME2R is active, read_qza can be used to import pcoa_results.qza files. Import the metadata used for QIIME 2 procedures with read_q2metadata (a standard read_csv() or read_table() can also be used here for metadata text files).

```
uwunifrac <- read_qza("unweighted_unifrac_pcoa_results.qza")
metadata <- read_q2metadata("sample_metadata.txt")
```

This is where dplyr from tidyverse comes in. The mutate line converts SampleID to characters, the select line grabs the SampleID and the two dimensions that will be visualized (PC1 and PC2 in this case), and the left_join line adds the metadata to the data.

The data is passed to ggplot2. The rest is similar to producing the boxplot, but geom_point() is used instead of geom_boxplot() to create a scatter plot.

Setting color = Microbiota lets ggplot2 know to compare the Microbiota column in my data, which contains CeC and CeS.

The PC1 and PC2 percentages on the label can be found by opening uwunifrac, clicking on data, and then clicking on ProportionExplained.

legend.title and legend.text within theme() are used to set the legend font size.

```
uwunifrac$data$Vectors %>%
  mutate(`SampleID`=as.character(`SampleID`)) %>%
  select(SampleID, PC1, PC2) %>%
  left_join(metadata) %>%
  ggplot(aes(x = PC1,
             y = PC2,
             color = Microbiota)
  ) +
  labs(x = "PC1 (23.50%)", y = "PC2 (13.25%)") +
  geom_point(size = 4) +
  theme_bw(base_size = 18) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black"),
        legend.title = element_text(size = 14),
        legend.text = element_text(size = 16)) +
  scale_color_manual(values = c("skyblue", "goldenrod2"))

ggsave("UWUF_PCoA_Microbiota.png", width = 10, height = 6)
```
<p align="center">
  <img src="images/tutorial_8_beta_div_PCoA.png" alt="Simplest Beta diversity PCoA">
</p>

## Complex PCoA with multiple groups and polygons

### Preparing colors and ordering
The factor option is used to order the days properly when the legend is produced.

pcoa_scale is used for coloring points, while polygon_scale is used for shading in polygons. For shading, I used yellow for control, NA for the non-significant groups, and color for the significant groups to draw attention to the large distance between Control and Infected on day 7.

```
metadata$Group <- factor(metadata$Group, 
                         levels = c('Control, day 0', 'Control, day 3', 'Control, day 5', 
                                    'Control, day 7', 'Control, day 10', 'Control, day 14', 
                                    'Infected, day 3', 'Infected, day 5', 'Infected, day 7', 
                                    'Infected, day 10', 'Infected, day 14'))

pcoa_scale = c("#f0d87b",                                             #control day 0
               "#BAD7C0", "#79B686", "#25944A", "#006E26", "#004616", #greens for C
               "#FFC2C4", "#FC848A", "#EB3A48", "#B00620", "#69000C") #reds for IF

polygon_scale = c("#f0d87b",                 #control day 0
                  NA, NA, "#25944A", NA, NA, #green for C
                  NA, NA, "#EB3A48", NA, NA) #red for IF
```

### Making the figure
This time I set color = Group.

stat_chull() is the new addition here. color and fill are based on Group. The alpha value controls transparency of the shading in polygons, allowing for all points to be visible. geom = “polygon” draws lines from one point in to another in the same group until a polygon is formed.

pcoa_scale and polygon_scale from above are applied in scale_color_manual() and scale_fill_manual().

```
uwunifrac$data$Vectors %>%
  select(SampleID, PC1, PC2) %>%
  left_join(metadata) %>%
  ggplot(aes(x = PC1,
             y = PC2,
             color = Group)
  ) +
  labs(x = "PC1 (32.88%)", y = "PC2 (15.31%)") +
  geom_point(size = 4) +
  theme_bw(base_size = 18) +
  theme(text = element_text(face = "bold"),
        axis.text = element_text(color = "black"),
        legend.title = element_text(size = 15),
        legend.text = element_text(size = 14)) +
  stat_chull(aes(color = Group, 
                 fill = Group), 
             alpha = 0.4, 
             geom = "polygon") +
  scale_color_manual(values = pcoa_scale) +
  scale_fill_manual(values = polygon_scale)

ggsave("UWUF_PCoA_Group.png", width = 10, height = 6)
```
<p align="center">
  <img src="images/tutorial_9_beta_div_PCoA.png" alt="Beta diversity PCoA with multiple groups and specific shading">
</p>

### Ellipses instead of polygons
You have the option to remove stat_chull() and use ellipses instead of polygons.
* level is the confidence level, which can affect the size of the ellipse. E.g. 0.95 is a 95% confidence level (default).

```
  stat_ellipse(aes(color = Group, 
                   fill = Group), 
                   alpha = 0.4, 
                   geom = "polygon",
                   level = 0.95)
```

More info here:  
https://r-charts.com/correlation/scatter-plot-ellipses-ggplot2/

## Other resources
### Tutorials and examples of figures possible in ggplot2  
* https://ourcodingclub.github.io/tutorials/datavis/index.html  
* https://ourcodingclub.github.io/tutorials/data-vis-2/index.html

## Reference
Some examples in this tutorial were based off figures used in this publication:

Campos PM, Miska KB, Kahl S, Jenkins MC, Shao J, Proszkowiec-Weglarz M. Effects of _Eimeria tenella_ on cecal luminal and mucosal microbiota in broiler chickens. Avian diseases. 2022 Mar 1;66(1):39-52.
