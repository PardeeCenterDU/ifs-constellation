---
name: ifs-code-vetting
description: >-
  Audit IFs model code and verify suspected defects with targeted tests and controlled scenario comparisons.
---

# IFs code vetting

Record the available source revision and changes, locate the actual routines, and ask the relevant domain skill to check equations, units, conservation identities, and cross-model state. Rank issues by observable outputs and use DDDR to verify levers and dimensions. Distinguish confirmed source findings from hypotheses.

Use `ifs-scenario-file-compiler` to stage scenarios and `ifs-run-scenario-cli` to execute isolated baseline and variant forecasts and archive the named outputs. Pass manifests to José and `ifs-vet-two-runfiles`; compare relevant outputs and check for competing causes. Draft local issue briefs with exact source paths and stable symbols, observed and expected behavior, reproduction conditions, evidence paths, and the smallest justified change. Apply authorized fixes to the live checkout and run applicable Tier 3 reviews, builds, and tests.
