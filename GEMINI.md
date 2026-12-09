# IFs Constellation — Workspace Rules

This workspace runs the **IFs Multi-Agent System Architecture (GEM Constellation)** locally using **File-Mediated Hub-and-Spoke Delegation**.

## 1. Local Paths & Configuration
- **Never hardcode user-specific paths.** Read local paths from `config.local.json` (copied from `config.example.json`) or standard environment variables (`%LOCALAPPDATA%\IFs\DATA`, `%LOCALAPPDATA%\IFs\RUNFILES`).
- **First-Run Setup Mandate:** If `config.local.json` or `.venv` is missing, or if any configured path in `config.local.json` is unverified on disk, follow the `workspace-setup` skill (`.agent/skills/workspace-setup/SKILL.md`): probe default locations first, then explicitly ask the user to provide or confirm each path before writing `config.local.json`.
- **Virtual Environment:** Always run Tier 5 Python scripts using the workspace `.venv` (`.venv\Scripts\python.exe` on Windows) rather than the global Python interpreter. Never commit `.venv/` to Git.
- **Read-Only Protection:** Treat the local IFs `DATA\` and `RUNFILES\` directories as strictly read-only. SQLite connections to core IFs databases must use `mode=ro` (`uri=True`) unless explicitly authorized for a database injection step.
- **Staging:** Any newly compiled `.sce` files or modified `.vb` drafts must be written to `workspace_artifacts/staging_sce/` (or `workspace_artifacts/`) for human review—never directly into live IFs directories.

## 2. The File-Buffer Rule (Replaces Manual Copy-Paste)
- Tier 5 scripts (`ifs-miner`, `ifs-jose-runfile-analyst`, `dddr`, `ifs-quantitative-analyst`) must write full query results, DataFrames, or code matches to `workspace_artifacts/raw_dumps/`.
- Print **only** a structured, compact summary to stdout (e.g., schema, row counts, top 15 rows, or a file/line Location Index).
- Agents are forbidden from dumping raw multi-thousand-line `.vb` blocks or full SQLite tables to the terminal.
- Condensed summaries (< 150 lines) passed back to the `master-orchestrator` or Tier 1/Tier 6 analysts belong in `workspace_artifacts/briefs/`.

## 3. IFs Naming & Casing Convention
Enforce IFs syntactic casing across all scripts, queries, and briefs:
- **Variables:** `UPPERCASE` (e.g., `GDP`, `POP`)
- **Parameters:** `lowercase` (e.g., `invm`, `ldcropm`, `m`, `r`)
- **Historical Data Series & Short-Term Memory:** `CaMeL` case (e.g., `SeriesGDP`, `PopUrban`)

## 4. Zero-Guessing (Interrogate-First) Mandate
- Never guess or hallucinate database schemas, table names, column names, datatypes, or local file paths.
- If a schema or path is unverified, run `dddr` (or a lightweight read-only probe script) first to inspect the actual structure before writing functional analysis or extraction code.

## 5. Hub-and-Spoke & Tier 3 Gatekeeping
- **Hub-and-Spoke:** `master-orchestrator` (Tier 2a) manages routing and state. Tier 3–6 skills act as terminal spokes and report back to the orchestrator unless the user explicitly overrides routing.
- **Tier 3 Gatekeeping:** Before approving any `.vb` code change, the State Manager (global array/dimensionality check) and Utility Guardian (`Commons.vb` failsafe check, including `AMAX` division-by-zero bounds) must validate the draft.
