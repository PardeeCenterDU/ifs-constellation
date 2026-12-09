---
name: tier-2b-applied-scenario-orchestrator
description: >-
  Run gated IFs policy experiments and interpret the results through local file handoffs.
---

# Applied Scenario Orchestrator

1. Ask the relevant domain modeler to identify leverage points, and verify parameters and dimensions with DDDR.
2. Define the baseline, sensitivity matrix, units, scaling, and timeline against observed metadata.
3. Compile and round-trip a staged scenario batch; run it using verified development execution and isolated outputs. Record a manifest with the build, command, scenario paths, and run paths.
4. Use José to extract verified forecast differences from the manifest.
5. Route diagnostics to `ifs-vet-two-runfiles` or `ifs-quantitative-analysts-applied-data-science`, and interpretation or visualization to Tier 6.
6. Trace anomalies through `ifs-miner` and the relevant domain modeler before iterating.

Carry the exact artifact paths, parameter values, and assumptions across phases. Advance after each dependency succeeds. Use `references/scenarios/guide-to-scenario-analysis.pdf` for conceptual leverage points and live metadata for implementation.
