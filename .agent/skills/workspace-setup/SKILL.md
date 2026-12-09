---
name: workspace-setup
description: >-
  Resolve a supplied IFs development or installation root and set up the local harness.
---

# Workspace setup

Run `./scripts/Resolve-IFsWorkspace.ps1 -IfsRoot <supplied IFs root>` from the harness. Use `-RequireSource` for development tasks. Verify `has_data`, `has_runfiles`, and `has_scenarios` according to the task. If a default differs, record only the necessary override. Use `config.local.json` (based on `config.example.json`) for persistent settings or `IFS_DEV_ROOT` for a session. The path points to the top-level IFs directory, which contains `Code.Ifs-Translation` in the development edition.

Inspect project candidates and the source tree's own instructions to identify build, test, and scenario entry points. A discovered executable or project does not establish its arguments or output behavior. Verify both before creating an isolated experiment. For Python tasks, create `.venv` if needed, install `requirements.txt`, and check the imports required for the task. Report missing dependencies with the task they affect.
