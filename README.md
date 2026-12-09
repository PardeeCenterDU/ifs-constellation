# IFs Constellation

Local multi-agent workspace for analyzing, maintaining, and updating the International Futures (IFs) forecasting model using **File-Mediated Hub-and-Spoke Delegation**.

## Repository Structure

```text
ifs-constellation/
├── GEMINI.md                  # Root workspace rules (auto-loaded by Antigravity)
├── config.example.json        # Template for local IFs paths
├── requirements.txt           # Python dependencies for Tier 5 scripts
├── .agent/
│   └── skills/                # Imported SKILL.md definitions
│       ├── master-orchestrator/
│       ├── ifs-miner/
│       ├── ifs-jose-runfile-analyst/
│       ├── dddr/
│       └── workspace-setup/
└── workspace_artifacts/       # Gitignored local output buffers
    ├── raw_dumps/             # Full .parquet, .csv, or .vb extracts
    ├── briefs/                # Condensed summaries (< 150 lines)
    └── staging_sce/           # Draft .sce / .vb files awaiting human review
```

## One-Time Setup

1. **Clone the repo** and open `ifs-constellation/` as your active workspace in Antigravity.
2. **Run guided setup (recommended):** Ask Antigravity *"Set up this workspace"* to run the `workspace-setup` skill. It will probe default IFs directories, ask you for any missing or custom paths, write `config.local.json`, and create a local `.venv`.
3. **Or configure manually:**
   - Copy `config.example.json` to `config.local.json` (gitignored) and update `ifs_data_dir`, `ifs_runfiles_dir`, `ifs_codebase_consolidated_dir`, and `run_file_vetting_dir` for your machine.
   - Create a local virtual environment and install Python dependencies:
     ```powershell
     python -m venv .venv
     .\.venv\Scripts\pip install -r requirements.txt
     ```
4. **Configure Antigravity settings:**
   - Set **Terminal Execution Policy** to **Ask for Approval** so agents cannot modify files outside `workspace_artifacts/` without your sign-off.
   - *(Optional)* Route `master-orchestrator` / architectural tasks to a higher-reasoning model and routine `ifs-miner` / `dddr` scans to a faster model (e.g., Flash).

## Adding New Skills

Add each new skill as a folder under `.agent/skills/<skill-name>/SKILL.md`, then commit and push so the rest of the team can pull it.
