---
name: ifs-historicalseries-for-analysis
description: >-
  Extract and analyze historical IFs series and optional preprocessor panels.
---

# IFs historical series

Use live `IFsHistSeries.db` and `DataDict.db` under `ifs_data_dir` by default. Resolve exact names, definitions, aggregation rules, units, missingness behavior, and country labels through DDDR and concordance; inspect each table for wide and long layouts. Query only needed series and years, preserve missingness and verified zero semantics, and validate join grain before pivoting or regression. Use read-only connections. The 762-indicator Parquet panels and manifest, regional crosswalks, and Epistemology Bible are optional assets under `ifs_derived_data_dir`. Verify their vintage, dimensions, and schemas before use.
