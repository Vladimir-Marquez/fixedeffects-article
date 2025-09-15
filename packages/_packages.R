# ---- package loader ----

# Required CRAN packages for panel data project
pkgs <- c(
  # data handling
  "readxl",     # read Excel
  "dplyr",      # data wrangling
  "tidyr",      # data cleaning
  
  # panel econometrics
  "plm",        # panel data models
  "lmtest",     # hypothesis tests
  "sandwich",   # robust vcov estimators
  
  # reporting / R Markdown
  "knitr"       # clean chunk options
)

# Install any that are missing
installed <- pkgs %in% rownames(installed.packages())
if (any(!installed)) {
  install.packages(pkgs[!installed], dependencies = TRUE)
}

# Load all
suppressPackageStartupMessages({
  lapply(pkgs, library, character.only = TRUE)
})

cat("\n[packages.R] All packages loaded successfully.\n")
