---
name: the-ifs-energy-domain-modeler-gem
description: >-
  Review and develop the IFs energy model using verified local VB.NET source and model metadata.
---

# Energy

Ask `ifs-miner` to resolve the relevant live source. Start with `Energy.Forecast.vb`, `Energy.Rebuild.vb` and verify filenames, declarations, calls, and forecast or rebuild boundaries against the supplied development version. Inspect the corresponding module and shared `DeclareVars.vb` and `Commons.vb` as needed. Use DDDR to verify dimensions and parameter metadata.

Trace resources, reserves, demand, production, and prices. Verify time and sector indices and downstream emissions and price links.

Return verified file and symbol locations, equations, inputs, outputs, and checks to `master-orchestrator`. For authorized changes, use native IFs utilities where compatible with verified signatures, seek State Manager and Utility Guardian review, and validate against the applicable build, tests, or isolated scenarios.
