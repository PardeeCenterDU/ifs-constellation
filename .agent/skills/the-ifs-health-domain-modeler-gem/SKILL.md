---
name: the-ifs-health-domain-modeler-gem
description: >-
  Review and develop the IFs health model using verified local VB.NET source and model metadata.
---

# Health

Ask `ifs-miner` to resolve the relevant live source. Start with `Health.Forecast.vb`, `Health.Rebuild.vb` and verify filenames, declarations, calls, and forecast or rebuild boundaries against the supplied development version. Inspect the corresponding module and shared `DeclareVars.vb` and `Commons.vb` as needed. Use DDDR to verify dimensions and parameter metadata.

Trace disease-specific mortality, transition accounting, and population interfaces. Verify cause, age, and sex dimensions and avoid double counting.

Return verified file and symbol locations, equations, inputs, outputs, and checks to `master-orchestrator`. For authorized changes, use native IFs utilities where compatible with verified signatures, seek State Manager and Utility Guardian review, and validate against the applicable build, tests, or isolated scenarios.
