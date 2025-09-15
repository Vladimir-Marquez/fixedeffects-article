# --- Load required packages ---
library(here)
library(readxl)    # for reading Excel
library(dplyr)     # for data cleaning
library(plm)       # for panel data models
library(lmtest)    # for robust tests
library(sandwich)  # for robust vcov estimators

# --- 1) Load the dataset ---
# Make sure your Excel has variables: id, t, robots, personal, remuneraciones, produccion
data <- read_xlsx(here("data", "mydata.xlsx"), sheet = "Sheet1")

# --- 2) Inspect ---
summary(data)
str(data)

# --- 3) Convert to panel data frame ---
pdata <- pdata.frame(data, index = c("id","t"))

# --- 4) Fixed effects models (within estimator) ---
# Employment (personal)
fe_emp <- plm(personal ~ robots + producción, 
              data = pdata, 
              model = "within", 
              effect = "individual")

# Wages (remuneraciones)
fe_wages <- plm(remuneraciones ~ robots + producción, 
                data = pdata, 
                model = "within", 
                effect = "individual")

# --- 5) Robust standard errors (clustered by id) ---
coeftest(fe_emp, vcov = vcovHC(fe_emp, type = "HC1", cluster = "group"))
coeftest(fe_wages, vcov = vcovHC(fe_wages, type = "HC1", cluster = "group"))

# --- 6) Print results nicely ---
summary(fe_emp)
summary(fe_wages)
