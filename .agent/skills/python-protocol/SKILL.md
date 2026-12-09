---
name: python-protocol
description: >-
  Run reproducible local Python probes and analysis for IFs development.
---

# IFs Python protocol

Resolve inputs with `scripts/Resolve-IFsWorkspace.ps1` and pass verified paths and task arguments into scripts. Use `.venv/Scripts/python.exe`. Probe unknown schemas with lightweight local reads, then continue with the verified schema. Use read-only URI connections for baseline SQLite inputs. Keep execution reproducible with explicit inputs, outputs, units, and validation checks. Save full results under `workspace_artifacts/` and summarize counts, warnings, and output locations. Provide a complete runnable script when the task calls for one.
