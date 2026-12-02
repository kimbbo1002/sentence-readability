# 01_load_clean.R - load and clean data
# Run from project root

library(tidyverse)

# Loading CommonLit Data
sentences_raw <- read_csv("data/raw/train.csv", show_col_types = FALSE)
glimpse(sentences_raw) # url_legal and license mostly NA values
n_raw <- nrow(sentences_raw)

sentences <- sentences_raw |> select(id, excerpt, target, standard_error)

# checking target direction: higher = easier
sentences |> arrange(target) |> slice(c(1, n())) |> pull(excerpt)