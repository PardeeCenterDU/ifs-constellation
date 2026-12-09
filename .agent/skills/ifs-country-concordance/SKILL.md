---
name: ifs-country-concordance
description: >-
  Crosswalk external and historical geography to verified IFs region labels.
---

# IFs country concordance

Read `references/geography/ifsconcordance.txt` and `references/geography/ifs-188-canonical-countries.txt`. For run-file alignment, probe that run’s Region dimension and use its labels and cohort. Choose the crosswalk column according to the input identifier system; validate cardinality and report duplicate or ambiguous keys before merging. Keep matched and unmatched inputs in separate artifacts with counts, and avoid silently guessing geopolitical mappings. The curated Top-500 workflow also uses `references/geography/IFs_Country_Synonyms_CLEAN.csv`.
