---
name: ifs-run-scenario-cli
description: Run a validated IFs .sce through the Windows net8 CLI in an isolated runtime, then save the named database in IFs RUNFILES and the exact scenario in Scenario/AntigravityProject.
---

# Run an IFs scenario from the command line

Use `workspace-setup` to identify the installation and `ifs-scenario-file-compiler` to validate or stage scenarios under `workspace_artifacts/staging_sce/`. This procedure covers the ordinary future forecast used by Autotune. For a rebuild, historic run, or another CLI version, inspect that build's CLI and storage paths first.

## Prepare the runtime

1. Verify the build and base year, the requested final calendar year, and the CLI's path resolution. The inspected CLI derives runtime paths from the executable directory, so changing only the current directory does not isolate it. Use a verified independent runtime under `workspace_artifacts/experiments/` with the executable and its dependencies under `<runtime>/net8/` and the matching IFs inputs in their normal relative locations. Keep mutable databases independent of the installed copies. Run one forecast at a time per runtime.
2. Copy the validated scenario byte-for-byte to `<runtime>/Scenario/Working.sce`. For a baseline use an explicit verified no-change scenario with the same forecast horizon. Seed `<runtime>/RUNFILES/Working.run.db` from the selected build's clean `IFsBase.run.db` before every run, including the first. Initialize `RUNFILES/SAMWorking.db` from `DATA/SAMBase.db` for builds that use it. Autotune also refreshes `RUNFILES/ifsForDyadicWork.db` from `DATA/IFsForDyadic.db` when present. Verify any other mutable inputs against the selected build and reset them to the same starting state for each variant.
3. Use a fresh workspace output directory for logs and the manifest for each run tag. Resolve the destination IFs installation separately from the isolated runtime. Before launch, check that neither final filename below already exists. Choose a fresh tag if either does. Ensure `RUNFILES/progress.txt` is absent before launch in the isolated runtime so a previous final year cannot be mistaken for completion.

## Launch and verify

For the verified Autotune-compatible interface, set `$runtime` to the resolved isolated root, `$endYear` to the final calendar year, `$runTag` to a unique filename-safe tag, and `$consoleLog` to an absolute path in the new output directory. Run from `<runtime>/net8/` and wait for the process:

```powershell
Push-Location (Join-Path $runtime 'net8')
try {
    & .\ifs.exe 5 $endYear -1 true true 1 false --log "$runTag.txt" --websessionid $runTag *> $consoleLog
    $exitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
```

The positional arguments are mode, final calendar year, session, monitor, verbose, process, and historic flag. Here mode `5` is regular execution, `-1` uses the root working files, process `1` forecasts, and `false` selects future mode. IFs reads `Working.sce` from the runtime. The command takes no scenario filename argument in this mode. Capture the console independently of the CLI log option.

Require exit code zero and newly generated `RUNFILES/progress.txt` with the requested year in the first comma-separated field of its last nonblank row. Autotune also parses the last field as WGDP. Verify the expected output exists, can be opened as SQLite in read-only mode, and contains the requested forecast coverage. `Working.run.db` already existed as a seed, so its presence alone is insufficient. Inspect logs and retain failure evidence if any completion check fails.

## Save and hand off

After successful verification and before any reset, save the pair to the selected IFs installation:

| Isolated runtime source | Destination in the IFs installation |
| --- | --- |
| `RUNFILES/Working.run.db` | `RUNFILES/Working.<run-tag>.run.db` |
| `Scenario/Working.sce` | `Scenario/AntigravityProject/Working.<run-tag>.sce` |

Create `Scenario/AntigravityProject` if needed. Use the same tag for both files and copy without overwriting. Confirm the database is self-contained. If SQLite WAL data remains, use a SQLite backup to produce a standalone result before copying it. Check that both copies exist, the scenario bytes match, and the destination database opens read-only. If only one copy succeeds, record the partial save and complete the missing copy only after verifying the existing file belongs to this run. Keep progress and console logs and any auxiliary outputs required by the hypothesis in the workspace output directory. On reuse, reset the isolated working inputs before the next launch.

Record a manifest with the run tag, executable path and build or hash, source revision if verified, runtime root, command and working directory, starting base path and fingerprint, base and final years, staged and archived scenario paths, archived run path, logs, and completion status. Give successful manifest entries to José and `ifs-vet-two-runfiles`.

## Local references

- In IFs Companion, `ifs-autotune/backend/ifs/run_ifs.py` defines the command, working directory, dyadic refresh, progress check, artifact names, and reset. Its Python wrapper also depends on Autotune's database and calibration configuration. Use the executable directly for a prebuilt `.sce`.
- In the matching model checkout, inspect `src/IFs.Cli/Arguments.vb` and `src/IFs.Cli/Vanilla.vb` for argument order, mode and process dispatch, and working paths.
