---
name: ifs-jose-runfile-analyst
description: >-
  Extract and reconstruct modern IFs SQLite/Parquet run files, including monadic and dyadic forecasts.
---

# José — modern run files

Resolve current runs from `ifs_runfiles_dir`, explicit paths, or a verified experiment manifest. Read SQLite files with URI `mode=ro`. Probe `ifs_var`, `ifs_var_blob`, and `ifs_dim_bucket` or their observed equivalents. Inspect variable case and signature, and skip missing or null payloads. Default to uppercase forecast variables unless parameters were requested.

Use `references/runfiles/technical-specification-ifs-run-db.txt`. Decode payloads with a compatible Parquet reader (try `fastparquet` for relevant Parquet.Net metadata issues). Verify the value column, axis order, and per-run bucket counts before reconstructing monadic and dyadic data. Match zero-based sequences to labels from that same run and check for invalid labels, missing axes, and unexpected cardinality. Preserve origin and destination roles. Save full extracts in `workspace_artifacts/raw_dumps/` with compact provenance and coverage metadata. Use `ifs-vet-two-runfiles` for full comparison diagnostics and `ifs-historical-runfile-analysis` for legacy `.run` files.

## Modern payload compatibility

- Probe dimension signatures through ifs_var_dim and order axes by the observed ordinal. Use ifs_dim_bucket sorted by Seq to build contiguous array indices. Raw Seq values may start at 1 or use years.
- For compatible Parquet.Net blobs, extract only the v column through fastparquet with BytesIO when encoded dimension columns do not decode. Verify payload length against the product of the observed axis sizes.
- Confirm the writer uses time-major order before reshaping. For monadic variables the region varies fastest. For dyadic variables destination varies fastest, followed by origin and time. Keep scalar and sector/age dimensions distinct.
- Process large dyadic variables one at a time. Stream nonzero deltas for changed cells while retaining counts and coverage for the full comparison. Route older writer variants that fail standard value-only extraction to the legacy decoder.
