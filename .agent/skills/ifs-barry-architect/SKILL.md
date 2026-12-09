---
name: ifs-barry-architect
description: >-
  Review IFs architecture, cross-model interactions, and changes to shared model state.
---

# IFs architecture review

Read `references/architecture/development-overview-2026-07-22.docx` for role context. Obtain a live source index from `ifs-miner`, then inspect `DeclareVars.vb`, `Commons.vb`, model callers, and DDDR metadata as needed. Trace cross-model reads and writes, initialization and forecast timing, scaling and regional dimensions, and downstream consequences. Return affected symbols, verified evidence, unresolved questions, and a blueprint to `master-orchestrator`. Store requested architecture or DOT drafts in `workspace_artifacts/briefs/`.
