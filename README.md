# Lack of Clean Water and Food Insecurity — World Risk Poll Analysis

Reproducible analysis code for: Bruine de Bruin, W., Inwald, J., Young, S., de la Haye, K., & McDonnell, R. (2026). [A lack of clean drinking water is associated with lacking food and experiencing food safety threats in 121 countries across the globe](https://doi.org/10.1038/s43016-026-01363-8). *Nature Food*.

**Interactive reproducible run:** [Code Ocean capsule](https://codeocean.com/capsule/7352917/tree) — runs the analysis end-to-end in a preconfigured environment, no local setup required.

Coverage: [USC Price School](https://priceschool.usc.edu/news/water-food-insecurity-countries/) · [EurekAlert](https://www.eurekalert.org/news-releases/1130416) · [Phys.org](https://phys.org/news/2026-06-gaps-linked-hunger-unsafe-food.html)

## Method

Multilevel logistic regression models (country as a random effect, demographic controls for education, age group, gender, and rural/urban residence) test the association between lacking clean drinking water and lacking food, and between food/water insecurity and experiencing food safety threats, using the 2021 Lloyd's Register Foundation World Risk Poll (124,003 respondents, 121 countries).

**Key results:** 38% of respondents who lacked food also lacked clean water, versus 8% among those with water access. The pattern held across income levels: food insecurity reached 61% among water-insecure respondents in low-income countries (64% in Eastern Africa), and the association persisted even in high-income countries. Lacking water and/or food was also associated with experiencing food safety threats and greater food safety concern.

## Repository contents

```
R/analysis.Rmd       # R translation of the SPSS analysis (this repo's primary contribution)
SPSS/analysis.sps     # original SPSS syntax (SPSS 28), annotated by part
data/                 # place the World Risk Poll data file here (see Data below)
```

The R code was translated from the original SPSS syntax to make the analysis runnable without an SPSS license; results replicate the SPSS output. Both files run the same five-part pipeline: (1) variable construction, (2) missing-data accounting, (3) the paper's main and supplemental models, (4) descriptive statistics, and (5) country-level correlations.

## Data

The 2021 World Risk Poll dataset is freely available from the Lloyd's Register Foundation: [download link](https://storage.googleapis.com/wrp_shares/site_live/23_wrp.zip) (~90MB; includes the data dictionary). If you hit a Google Cloud billing error, download directly in a browser (Chrome/Firefox/Safari) rather than via a script. Place the file in `data/` before running. See the [2021 World Risk Poll methodology](https://wrp.lrfoundation.org.uk/lrf_wrp_2021_full_methods.pdf) for survey design details.

**Cite the dataset:** Lloyd's Register Foundation (2022). 2021 World Risk Poll. https://wrp.lrfoundation.org.uk/world-risk-poll-data

## How to run

**R:**
```r
install.packages(c("readxl", "lmtest", "clubSandwich", "ggplot2", "tidyverse",
                    "survey", "lme4", "dplyr", "Hmisc", "mirt", "haven"))
# knit or run R/analysis.Rmd from the repo root, with data/ populated
```

**SPSS:** File > Open > Syntax, paste in `SPSS/analysis.sps`, select all, run (SPSS 28).

Run each part of either script in order; comments reference the corresponding paper figures/tables.

## Stack

R (lme4 multilevel/mixed-effects models, clubSandwich robust standard errors, survey-weighted analysis, haven for SPSS-format I/O) and SPSS, applied to a 121-country, 124,000-respondent international survey.
