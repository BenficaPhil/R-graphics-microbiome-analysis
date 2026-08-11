# R graphics for microbiome analysis
R scripts and workflows for producing customizable figures for microbiome data, such as data from QIIME 2 outputs or differential abundance analysis (e.g. MaAsLin, LEfSe) results.

Some examples are shown below.
* microViz taxa bar plot
* Alpha diversity box plot: Treatment * Time point
* Alpha diversity box plot: Genetic Line * Treatment
* Alpha diversity box plot: Pairwise comparison on 4 treatments
* Beta diversity PCoA with polygons
* MaAsLin3 result plotted with emmeans interaction plot
* MaAsLin2 pairwise results plotted with box plot and compact letter display
* LEfSe results plotted with ggplot2

## microViz taxa bar plot
From the microViz_taxa_barplot.R script.

Genus-level bar plots comparing 4 treatments for A) cecum and B) ileum from the following publication:

Campos PM, Greene ES, Proszkowiec-Weglarz M, Dridi S. Effects of heat stress and depressed feed intake on the cecal and ileal microbiota of broiler chickens. Poultry Science. 2025 Jul 23:105591.

<p align="center">
  <img src="images/microViz_taxa_barplots.png" alt = "microViz taxa bar plots">
</p>

Treatments:
* TN = Thermoneutral (Control)
* PF = Pair-fed group (Control temp, decreased feed intake equal to CHS)
* CHS = Chronic heat stress
* AHS = Acute heat stress

## Alpha diversity box plot: Treatment * Time point
I show how to make this figure in my Tutorial document (see Tutorial.md).

This plot shows the effect of _Eimeria tenella_ on Observed features (ASVs) at different time points, showing a difference at day 7 (the peak of infection) and day 14.  

Campos PM, Miska KB, Kahl S, Jenkins MC, Shao J, Proszkowiec-Weglarz M. Effects of _Eimeria tenella_ on cecal luminal and mucosal microbiota in broiler chickens. Avian diseases. 2022 Mar 1;66(1):39-52.

<p align="center">
  <img src="images/tutorial_7_alpha_div_boxplot.png" alt = ""Box plot showing effects of Eimeria tenella infection on alpha diversity at different time points">
</p>

## Alpha diversity box plot: Genetic Line * Treatment 
This plot shows the effect of heat stress on richness in cecal microbiota of broilers was different in ancestral vs. modern (slow-growing vs. fast-growing) genetic lines. Observed features (ASVs) were increased by heat stress in the JF and ACRB lines, while they were instead decreased in the more modern 1995 and 2015 lines.

Campos PM, Schreier LL, Proszkowiec-Weglarz M, Dridi S. Cecal microbiota composition differs under normal and high ambient temperatures in genetically distinct chicken lines. Scientific reports. 2023 Sep 25;13(1):16037.

<p align="center">
  <img src="images/alpha_diversity_boxplot_genetic_line_HS.png" alt = "Box plot showing effects of heat stress on alpha diversity in different genetic lines">
</p>

Genetic lines:
* JF = Jungle Fowl (ancestral)
* ACRB = Athens Canadian Random Bred (e.g. 1950s)
* L1995 = 1995 Random Bred
* L2015 = Modern Random Bred

Treatments:
* TN = Thermoneutral (Control)
* HS = heat stress

## Alpha diversity box plot: Pairwise comparison on 4 treatments
This plot compares 4 treatments from the same study as the microViz taxa bar plot.

<p align="center">
  <img src="images/alpha_diversity_boxplot_pairwise_HS.png" alt = "Box plot showing effects of heat stress or feed intake (pair-fed group) on alpha diversity">
</p>

## Beta diversity PCoA with polygons
I show how to make this figure in my Tutorial document (see Tutorial.md).

Polygons and shading on the day 7 groups are used to show a large distance (unweighted UniFrac) between Control and Infected during this tine point. This figure is a variation on the one used in the below publication.

Campos PM, Miska KB, Kahl S, Jenkins MC, Shao J, Proszkowiec-Weglarz M. Effects of _Eimeria tenella_ on cecal luminal and mucosal microbiota in broiler chickens. Avian diseases. 2022 Mar 1;66(1):39-52.

<p align="center">
  <img src="images/tutorial_9_beta_div_PCoA.png" alt = "Beta diversity PCoA unweighted UniFrac">
</p>

## MaAsLin3 result plotted with emmeans interaction plot
From the maaslin_emmeans_interaction_plot.R script.

This plot shows that MaAsLin found there was a significant interaction (q = 0.008) of piglet growth group (fast vs. slow) and sex (male vs. female) on arginine biosynthesis MetaCyc pathways (data obtained via HUMAnN3 on shotgun metagenomics sequences). From the visual, we can see the difference in abundance is in females.

As our model formula included a random effect and covariates (~ PerfGroup * Sex + (1|SowID) + BirthWeight + Reads), this figure is the closest representation of the model results, as opposed to plotting only the raw or transformed relative abundances.

This data was presented in a poster at the ASM Microbe conference in June 2026 and a manuscript is in progress.

>Title: Characterizing Associations between Gut Microbiome and Growth in Pre-Weaned Piglets  
>Authors: Philip M. Campos, KaLynn Harlow, Nora M. Bello, Olga Postnikova, Katie Summers, and Cary P. Davies

<p align="center">
  <img src="images/maaslin_emmeans_interaction_plot.png" alt = "MaAsLin3 result plotted with emmeans interaction plot">
</p>

## MaAsLin2 result plotted with box plot and compact letter display
From the maaslin_abun_boxplot_multi_comp.R script.

This experiment from University of Maryland compared the effects of 6 diets (delayed or fully fed normal diet, and 4 oral gavage delivered diets named SP Complete, SP Dextrin, SP Casein, and SP Oil) on relative abundance of 16S bacteria in 2- or 4-day-old chicks. To allow pairwise comparison of all groups, compact letter display was used to indicate the MaAsLin2 results. In this example of _Clostridium_, we can see diet has the potential to greatly affect some bacterial abundances in 2-day-old chicks.

This is how to interpret the letters:
* Groups with completely different letters are significantly different (q < 0.05), e.g. a vs. b
* Groups sharing letters are not significantly different, e.g. multiple groups can share “a”
* There can be combined letters such as “ab” that are not significantly different to >1 sets of groups
  * e.g. ab is not different to a or b, but it is different to c

The results will later be submitted for publication by Panpradub Sinpru.

<p align="center">
  <img src="images/maaslin_abun_boxplot_multi_comp.png" alt = "MaAsLin2 result plotted with relative abundance">
</p>

## LEfSe results plotted with ggplot2
From the lefse_results_plot.R script.

Although I am phasing out LEfSe in favor of MaAsLin for differential abundance analyses, these plots were useful for publishing various differential abundance results. The plot could potentially be repurposed to display results from MaAsLin or other programs by replacing effect size with coefficients. These plots summarize multiple results and the direction of each effect without requiring multiple plots.

<p align="center">
  <img src="images/lefse_results_plot.png" alt = "LEfSe results plot example">
</p>
