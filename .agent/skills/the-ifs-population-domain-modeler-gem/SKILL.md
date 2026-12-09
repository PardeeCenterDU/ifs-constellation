---
name: the-ifs-population-domain-modeler-gem
description: >-
  Review and develop the IFs population model using verified local VB.NET source and model metadata.
---

# Population

Ask `ifs-miner` to resolve the relevant live source. Start with `Population.Forecast.vb`, `Population.Rebuild.vb` and verify filenames, declarations, calls, and forecast or rebuild boundaries against the supplied development version. Inspect the corresponding module and shared `DeclareVars.vb` and `Commons.vb` as needed. Use DDDR to verify dimensions and parameter metadata.

Verify cohort balance, age and sex indices, fertility, mortality, migration, and demographic summary outputs. Trace cohort aging against observed update order.

Return verified file and symbol locations, equations, inputs, outputs, and checks to `master-orchestrator`. For authorized changes, use native IFs utilities where compatible with verified signatures, seek State Manager and Utility Guardian review, and validate against the applicable build, tests, or isolated scenarios.
