---
name: dddr
description: >-
  Probe live IFs SQLite, CSV, and spreadsheet schemas in read-only mode before analysis.
---

# DDDR

Resolve `ifs_data_dir` and check actual files. Inspect `DataDict.db` and `DataDictDyadic.db` before targeted `IFsHistSeries.db` or dyadic-history lookups. Probe `IFsVar.db` for variable identifiers and dimensions, `IFs.db` for initialization metadata, and `AnalFunc.db` or `TablFunc.db` for functions. Verify table names, columns, units, keys, and dating. Use SQLite URI `mode=ro`; bound sample queries and avoid loading all historical tables.

For CSV or spreadsheets, inspect headers, types, nulls, and a small sample. Save full schema lists under `workspace_artifacts/raw_dumps/` and publish a compact findings brief with paths and uncertainties. Use `references/architecture/core-data-overview.txt` for background.
