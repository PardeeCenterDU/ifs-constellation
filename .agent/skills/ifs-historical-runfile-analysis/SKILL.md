---
name: ifs-historical-runfile-analysis
description: >-
  Analyze legacy IFs runs, historical cohorts, and cross-vintage forecast changes.
---

# Historical run-file analysis

Use optional `ifs_archive_root` and `ifs_derived_data_dir`. Discover an archive manifest, registry, run files, and available derived panels. Report unavailable archive inputs for historical-only work while continuing any supported current-build work. Use `references/runfiles/legacy-run-specification.docx`, `references/runfiles/legacy-architecture-and-cohorts.md`, and `references/runfiles/archive-extractor-and-rebaser.md` for historical decoding and rebasing methods. Treat embedded old file paths and counts as examples.

For modern SQLite payloads use José; for legacy binaries verify the matching FILL.BAS and IFS.VAR definitions and offsets. Match country cohorts and base-year coverage before comparing or performing Method A rebasing. When applicable verify structural parity, extract deltas, classify active trajectories, and prepare a compact dashboard input. Record actual versions, coverage, and whether derived or raw sources were used.
