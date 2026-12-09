# IFs Constellation workspace rules

- Use .agent/skills/master-orchestrator/SKILL.md for routing. Use .agent/skills/workspace-setup/SKILL.md to resolve the local installation and source tree.
- Resolve standard IFs paths from the supplied IFs root using scripts/Resolve-IFsWorkspace.ps1. Never embed personal paths. Verify identifiers, schemas, dimensions, and source locations against the active build before using them.
- Open baseline DATA and existing RUNFILES SQLite files with mode=ro and uri=True. Treat the supplied scenarios as inputs. Stage generated scenarios in workspace_artifacts/staging_sce/. Put isolated experiment runs and derived databases in workspace_artifacts/experiments/. Apply changes to baseline data only when explicitly authorized.
- For authorized model changes, inspect and edit live VB.NET source in Code.Ifs-Translation/src/IFs.Core/Models/. Check forecast, rebuild, shared declarations, and callers as appropriate. Use the State Manager and Utility Guardian to review relevant changes, then use verified build and test entry points. Preserve existing worktree changes.
- Before running IFs, verify the executable or project, arguments, input root, output behavior, and which source/build produced the runner. If the runner writes to fixed IFs paths, use a verified isolated runtime copy or report the blocker before launch.
- Use .venv/Scripts/python.exe for Python workflows. Execute local probes directly. Save full extracts to workspace_artifacts/raw_dumps/, briefs under 150 lines to workspace_artifacts/briefs/, and keep stdout compact. Pass verified paths, schemas, dimensions, and provenance in file-based handoffs.
- IFs casing is UPPERCASE for variables, lowercase for parameters, and CaMeL for historical series and short-term memory.
- Resolve shared reference paths from the repository root. See references/index.md. Use source, live metadata, and current workspace rules as the authority for development behavior.
