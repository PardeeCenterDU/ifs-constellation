---
name: ifshistseries-and-datadict
description: >-
  Export the curated Top-500 panel from live IFs historical series.
---

# IFs Top-500 historical export

Use live `IFsHistSeries.db` read-only and select explicitly requested Top-500 series by `Utility_Score` in `references/data/IFs_Master_DataDict_With_Coverage.csv`. Map `Input_Variant` to `IFs_Standard` using `references/geography/IFs_Country_Synonyms_CLEAN.csv`; log rejected geography and missing tables. Detect long and wide schemas using column names. Exclude codes, notes, sources, and units from measured values.

Write per-table CSV partitions with Country, Year, Variable, Value, Source_Table. Finalize each partition before checkpointing it, and replace its partition on retry to avoid duplicate exports. Assemble `IFs_Top500_LongSeries.csv` from completed partitions and keep checkpoints and logs under a per-task directory under `workspace_artifacts/raw_dumps/`.
