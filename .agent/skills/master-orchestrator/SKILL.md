---
name: master-orchestrator
description: >-
  Coordinate IFs development, analysis, and scenario workflows using verified file-based dispatch.
---

# Master Orchestrator

Resolve the IFs workspace first. For each phase, record the objective, verified source/data paths and schemas, constraints, provenance, and expected artifact paths. Load and apply the relevant skill locally, or dispatch through supported agent tools. Carry evidence forward and advance when each dependency finishes. Ask only for missing decisions or inputs the harness cannot resolve.

| Task | Skill |
| --- | --- |
| Local source locations | `ifs-miner` |
| Metadata and schemas | `dddr` |
| Architecture | `ifs-barry-architect` |
| Code audit and empirical verification | `ifs-code-vetting` |
| Variable and helper review | `ifs-state-manager-gem`, `utility-guardian-for-ifs-development-core-function-logic` |
| Current forecast extraction | `ifs-jose-runfile-analyst` |
| Pairwise forecast diagnostics | `ifs-vet-two-runfiles` |
| Legacy runs and cohorts | `ifs-historical-runfile-analysis` |
| Data harmonization and extraction | `ifs-quantitative-analysts-applied-data-science` |
| Literature and external datasets | `ifs-pathfinder-solving-problems-and-doing-research` |
| Geography | `ifs-country-concordance` |
| Scenario design and staging | `tier-2b-applied-scenario-orchestrator`, `ifs-scenario-file-compiler` |
| CLI forecast execution and run archiving | `ifs-run-scenario-cli` |
| Interpretation and charts | `ifs-synthesis-analyst-the-narrator`, `ifs-visualization-architect-tier-6` |

Select the matching domain-modeler skill by its declared description. Require Tier 3 review and applicable tests before accepting authorized model patches. For historical ingestion, audit baseline metadata, locate external sources if needed, probe inputs, harmonize geography and units, and stage any authorized SQL changes for review. Use `references/architecture/development-overview-2026-07-22.docx` for role context. See `GEMINI.md` for artifact and safety rules.
