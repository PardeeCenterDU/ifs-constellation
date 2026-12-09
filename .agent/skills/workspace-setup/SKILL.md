---
name: workspace-setup
description: Guided first-run setup for IFs Constellation. Probes default IFs directories, asks the user for missing or custom local paths, writes config.local.json, and creates a local .venv from requirements.txt.
---

# Workspace Setup (First-Run Onboarding)

Use this skill when setting up `ifs-constellation` on a new machine, or whenever `config.local.json` or `.venv` is missing.

## Step 1: Probe Current State (Read-Only)
1. Check whether `config.local.json` and `.venv` already exist in the repository root.
2. Read `config.example.json` to get the required configuration keys:
   - `ifs_data_dir`
   - `ifs_runfiles_dir`
   - `ifs_codebase_consolidated_dir`
   - `run_file_vetting_dir`
3. Probe default locations on the user's machine (without modifying anything):
   - `%LOCALAPPDATA%\IFs\DATA`
   - `%LOCALAPPDATA%\IFs\RUNFILES`
4. Check available Python (`python --version`) and `pip` versions.

## Step 2: Ask the User for Clarifications (Zero-Guessing)
**Never guess or silently fill in missing local paths.** Present what you found from Step 1 and explicitly ask the user to confirm or provide:
1. **`ifs_data_dir`**: Path to the local IFs `DATA` directory (note whether `%LOCALAPPDATA%\IFs\DATA` was found or not).
2. **`ifs_runfiles_dir`**: Path to the local IFs `RUNFILES` directory (note whether `%LOCALAPPDATA%\IFs\RUNFILES` was found or not).
3. **`ifs_codebase_consolidated_dir`**: Path to the consolidated IFs VB codebase directory, or confirm leaving `""` if unused.
4. **`run_file_vetting_dir`**: Path to the run-file vetting directory, or confirm leaving `""` if unused.
5. **Virtual Environment Confirmation**: Confirm creating `.venv` in the repo root and installing `requirements.txt` into it.

Wait for the user's reply before writing `config.local.json` or creating `.venv`.

## Step 3: Apply Configuration & Create `.venv`
1. Write `config.local.json` with the user-confirmed paths (valid JSON, properly escaped Windows backslashes).
2. Verify that any non-empty directory paths in `config.local.json` exist on disk; warn the user if any path is unreachable.
3. If `.venv` does not exist, create it and install dependencies:
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\python.exe -m pip install --upgrade pip
   .\.venv\Scripts\pip.exe install -r requirements.txt
   ```

## Step 4: Smoke Check
Run a quick read-only import check using `.venv\Scripts\python.exe` to confirm `pandas`, `pyarrow`, `fastparquet`, `numpy`, `statsmodels`, `scipy`, and `scikit-learn` import cleanly, then report the completed setup to the user.
