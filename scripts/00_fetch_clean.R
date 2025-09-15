# ---- packages ----
suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
  library(tidyr)
})

# ---- paths ----
RAW_PATH <- "mydata_raw.xlsx"   # raw input Excel
OUT_PATH <- "mydata_panel.csv" # cleaned CSV
SHEET    <- "Sheet1"            # change if needed

if (!file.exists(RAW_PATH)) {
  stop("Raw file not found at: ", RAW_PATH,
       "\nPut your Excel there or update RAW_PATH.")
}

cat("\n[Reading raw data]\n")
raw <- read_xlsx(RAW_PATH, sheet = SHEET)

# ---- normalize names ----
names(raw) <- tolower(trimws(names(raw)))
cat("Columns found:", paste(names(raw), collapse = ", "), "\n")

# ---- helper: pick the first matching column ----
pick_first <- function(df, candidates) {
  hit <- intersect(candidates, names(df))
  if (length(hit) == 0) return(NA_character_) else return(hit[1])
}

# ---- map raw names to canonical names ----
map <- list(
  id             = pick_first(raw, c("id","state","estado","region")),
  t              = pick_first(raw, c("t","time","month","fecha","periodo")),
  personal       = pick_first(raw, c("personal","empleo","empleados","trabajadores")),
  remuneraciones = pick_first(raw, c("remuneraciones","wages","salarios","compensacion")),
  robots         = pick_first(raw, c("robots","robot_exposure","inversion","inversion_robots")),
  produccion     = pick_first(raw, c("produccion","output","productividad","production"))
)

missing <- names(map)[is.na(unlist(map))]
if (length(missing)) {
  stop("Missing required columns in raw file: ", paste(missing, collapse = ", "),
       "\nAvailable columns: ", paste(names(raw), collapse = ", "))
}

# ---- select & rename to canonical ----
data <- raw %>%
  select(
    id             = all_of(map$id),
    t              = all_of(map$t),
    personal       = all_of(map$personal),
    remuneraciones = all_of(map$remuneraciones),
    robots         = all_of(map$robots),
    produccion     = all_of(map$produccion)
  )

# ---- coerce types ----
data <- data %>%
  mutate(
    id   = as.integer(id),
    t    = as.integer(t),
    across(c(personal, remuneraciones, robots, produccion),
           ~ suppressWarnings(as.numeric(.x)))
  )

# ---- sanity checks ----
cat("\n[Sanity checks]\n")
cat("Rows:", nrow(data),
    "| ID range:", min(data$id, na.rm = TRUE), "–", max(data$id, na.rm = TRUE),
    "| Time range:", min(data$t, na.rm = TRUE), "–", max(data$t, na.rm = TRUE), "\n")

# missing observations
na_counts <- sapply(select(data, personal, remuneraciones, robots, produccion),
                    function(x) sum(is.na(x)))
cat("NAs per variable:", paste(names(na_counts), na_counts, sep = "=", collapse = ", "), "\n")

# ---- drop rows with missing required vars ----
before <- nrow(data)
data <- drop_na(data, id, t, personal, remuneraciones, robots, produccion)
dropped <- before - nrow(data)
cat("Dropped rows with missing values:", dropped, "\n")

# ---- final summary ----
cat("\n[Final summary]\n")
print(summary(data))

# ---- save cleaned CSV ----
dir.create(dirname(OUT_PATH), showWarnings = FALSE, recursive = TRUE)
write.csv(data, OUT_PATH, row.names = FALSE)
cat("\nSaved cleaned data to:", OUT_PATH, "\n")
