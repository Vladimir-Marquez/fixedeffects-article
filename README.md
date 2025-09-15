![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)
![R](https://img.shields.io/badge/R-4.3.2-blue)
![Status](https://img.shields.io/badge/status-active-success)

# Fixed Effects Panel Data Article

This repository contains the data cleaning scripts, analysis, and reproducible code for estimating **fixed effects panel data models** of employment, wages, and automation in the Mexican automotive industry.

The project is structured as an **RStudio Project** and uses [`renv`](https://rstudio.github.io/renv/) for reproducibility.  
All code, data cleaning, and analysis steps are open and reproducible.

---

## 🔎 Repository Structure

```

fixedeffects-article/

fixedeffects-article/
├── .github/workflows/
│   └── render.yml          
│
├── R/
│   └── _packages.R         
│
├── analysis/
│   ├── fixedeffects_article.R      # Main R script for analysis
│   └── fixedeffects_article.Rmd    # R Markdown report (knittable to HTML/PDF/Word)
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

## 🚀 Reproducibility

This project uses **renv** to ensure that the same package versions are used across machines.

### 1. Clone the repository
```bash
git clone https://github.com/Vladimir-Marquez/fixedeffects-article.git
cd fixedeffects-article
2. Open in R (or RStudio)  
3. Run:

```r
install.packages("renv")
renv::restore()
rmarkdown::render("analysis/fixedeffects_article.Rmd")
```

## Dependencies

This project relies on the following R packages:

- [readxl](https://cran.r-project.org/package=readxl) - Excel import  
- [plm](https://cran.r-project.org/package=vars) - panel data models
- [lmtest](https://cran.r-project.org/package=lmtest)     - hypothesis tests
- [sandwich](https://cran.r-project.org/package=sandwich)   - robust vcov estimators
- [ggplot2](https://cran.r-project.org/package=ggplot2) - plotting  
- [renv](https://cran.r-project.org/package=renv) - reproducible environments  

