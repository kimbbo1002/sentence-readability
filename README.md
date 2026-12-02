# What Makes English Texts Difficult to Read

A statistics project in R that compares how much vocabulary, grammar, and length each contribute to the readability of English reading passages.

## Research Question

**Which factor matters most for the readability of English texts: vocabulary, grammar, or length?**

1. Does each factor predict readability when the others are held constant?
2. Which factor has the strongest effect?

## Method

A multiple linear regression on standarized variables, so the coefficients (β) can be compared directly:
```
readability ~ sentence_length + avg_cefr_level + avg_word_length + dependency_distance
```

| Factor | Variable | Measure |
|--------|----------|---------|
| Length | `sentence_length` | Average words per sentence |
| Vocabulary | `avg_cefr_level` | Average CEFR level of the words (A1 = 1 ... C2 = 6) |
| Word Form | `avg_word_length` | Average letters per word |
| Grammar | `dependency_distance` | Average distance between grammatically linked words |

## Data

The raw data is **not included** in this repository.
Download it and place it in `data/raw/`:

| Dataset | Source | File |
|---------|--------|------|
| CommonLit Readability Prize | [Kaggle](https://github.com/jainshauryaj/CommonLit-Readability-Prize) | `data/raw/train.csv` |
| CEFR-J Wordlist | [openlanguageprofiles/olp-en-cefrj](https://github.com/openlanguageprofiles/olp-en-cefrj) | `data/raw/cefrj-vocabulary-profile-1.5.csv`, `octanove-vocabulary-profile-c1c2-1.0.csv` |

## Project Structure
```
R/                      # analysis notebooks, run in numbered order from inside R/
data/raw/               # original downloaded data (git-ignored)
data/processed/         # cleaned data and feature table
output/figures/         # plots
output/tables/          # result tables
```

## Author
Boyoung KIM