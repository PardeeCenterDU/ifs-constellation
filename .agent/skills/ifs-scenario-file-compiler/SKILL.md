---
name: ifs-scenario-file-compiler
description: >-
  Build, inspect, and validate native IFs scenario files against the configured model.
---

# IFs scenario compiler

Probe `IFsVar.db` and `IFS.grp` under `ifs_data_dir`, plus any needed `IFs.db` metadata. Resolve donor scenarios from `ifs_scenario_dir`. Verify the exact parameter, dimensions, allowed positions, default and interpolation semantics from the target build. Use `references/scenarios/guide-to-scenario-analysis.pdf` for conceptual background.

Stage new files under `workspace_artifacts/staging_sce/` and preserve the source scenario. Implement IFs native comma handling, including literal commas in labels. Match verified donor encoding and line endings and confirm accepted BOM behavior for the build. Preserve ragged DIMENSION1/2/3 fields and annual index alignment. Check duplicate parameter/dimension keys, expected year counts, and forbidden malformed values. Round-trip bytes through the target format and report a before/after parameter summary and exact staged paths.

## Native format checks

For builds using the documented native format, write Windows-1252 with CRLF and zero BOM. Validate those bytes after writing and verify that the header starts with the expected native keyword. Assemble native fields directly to avoid CSV quoting. On read, recover literal commas in verified labels such as Korea, Republic of using known region labels and the expected trailing dimensions and year count. Reject forbidden delimiters, nonfinite numbers, and unsupported numeric formats before saving a scenario.
