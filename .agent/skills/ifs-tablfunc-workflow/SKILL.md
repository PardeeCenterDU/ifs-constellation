---
name: ifs-tablfunc-workflow
description: >-
  Audit and re-estimate IFs bivariate table functions and stage validated candidate databases.
---

# IFs TablFunc workflow

Read live `TablFunc.db`, `AnalFunc.db`, `DataDict.db`, and `IFsHistSeries.db` under `ifs_data_dir` with read-only connections. Probe actual tables, active flags, slots, coverage, and function inventory. Treat previously classified CSVs as optional inputs under `ifs_derived_data_dir`. Check native `StdDev` functions in live source and quarantine questionable coordinate arrays before fitting.

Verify units and backward transforms before cross-sectional fits. Avoid duplicate log transforms; preserve slot mappings and compare fit, residuals, and range across candidate power or logistic functions. Audit old versus proposed coordinates and analytical flags. Use an isolated copy under `workspace_artifacts/experiments/` for candidate edits and place figures and validation summaries in workspace artifacts.
