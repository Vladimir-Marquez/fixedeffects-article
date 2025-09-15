![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)
![R](https://img.shields.io/badge/R-4.3.2-blue)
![Status](https://img.shields.io/badge/status-active-success)

\# VECM Article



This repository contains the code and data cleaning for my collaboration on the article "The expansive wave of the fifth long cycle in the United States: empirical evidence from the rate of profit 1940-2023". The project employs a Vector Error Correction Model (VECM) to examine the dynamic relationships within the U.S. economy. It is structured for reproducibility and clarity.

---



\#  Repository structure



```

vecm-article/

vecm-article/
├── .github/workflows/
│   └── render.yml          
│
├── R/
│   └── _packages.R         
│
├── analysis/
│   ├── vecm_article.R      # Main R script for analysis
│   └── vecm_article.Rmd    # R Markdown report (knittable to HTML/PDF/Word)
│
├── data/
│   ├── mydata.csv          # Cleaned dataset
│   └── mydata.xlsx         # Raw Excel dataset
│
├── renv/                   
│   ├── activate.R
│   ├── init_renv.R         
│   ├── settings.json
│   └── .gitignore
│
├── scripts/
│   └── 00_fetch_clean.R    # Data cleaning & preprocessing script
│
├── .gitignore              
├── CITATION.cff            
├── LICENSE.txt             
├── README.md               # This file
└── renv.lock               # Lockfile (reproducible package versions)

```

## How to reproduce

1. Clone the repository  
2. Open in R (or RStudio)  
3. Run:

```r
install.packages("renv")
renv::restore()
rmarkdown::render("analysis/vecm_article.Rmd")
```

## Dependencies

This project relies on the following R packages:

- [readxl](https://cran.r-project.org/package=readxl) – Excel import  
- [vars](https://cran.r-project.org/package=vars) – VAR/VECM models  
- [urca](https://cran.r-project.org/package=urca) – cointegration tests  
- [ggplot2](https://cran.r-project.org/package=ggplot2) – plotting  
- [renv](https://cran.r-project.org/package=renv) – reproducible environments  

