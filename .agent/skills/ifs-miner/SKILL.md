---
name: ifs-miner
description: >-
  Locate IFs model source, declarations, callers, and rebuild or forecast routines in the development checkout.
---

# IFs Miner

Use `ifs_models_dir` from the workspace resolver. Search live `*.vb` files, excluding `*.bak`, build outputs, and packaged snapshots. Start with `*.Forecast.vb` for forecast logic, `*.Rebuild.vb` for rebuilt data, and the corresponding module file, `Commons.vb`, and `DeclareVars.vb` for shared logic. Follow actual declarations and callers across the tree. Resolve split modules by their observed source locations. Economy may span Economy and Technology, environment may span Environment and Water, and infrastructure may span Infrastructure and Automobile.

Return a compact location index with file, line, symbol, and the role of each occurrence. Put long traces under `workspace_artifacts/raw_dumps/`. Record checkout provenance when it affects findings.
