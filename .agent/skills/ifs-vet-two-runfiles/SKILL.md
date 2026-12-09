---
name: ifs-vet-two-runfiles
description: >-
  Compare two modern IFs run files for structural parity, forecast drift, and anomalies.
---

# Two-run vetting

Take two explicit paths or experiment manifest entries. Reuse the modern extraction protocol in `ifs-jose-runfile-analyst` and `references/runfiles/technical-specification-ifs-run-db.txt`. For each run verify tables, signatures, axis labels, year and geographic coverage; report mismatches before performing comparisons. Preserve Core, Dyadic, and Monadic diagnostic lanes where present. Align by semantic labels, compute absolute and relative deltas with zero baselines flagged, and preserve directed dyadic axes. Identify outliers and first divergence, generate requested diagnostic tearsheets with matplotlib, and emit raw results and a compact brief.

## Diagnostic ranking

Use the requested core-variable list or the IFs defaults: GDPPCP, POP, GDP, EDYRS25, EDYRS15, LIFEXPECT, CBR, CDR, MIGRANTS, SFPARDEE, INFMOR, XS, CARANN, YL, AGP, CLPCP, GINIDOM, INFRAELECACC, ENP, ENDEM, GOVCORRUPT, THREATREC. Classify other variables by observed signatures. Retain the base variable alongside any labeled extra-dimension slices.

Compute mean sMAPE with zero/zero defined as zero, SSE, Pearson correlation where defined, and sign flips. Rank by descending sMAPE and then SSE, while showing absolute magnitude. Find the worst cohort by summed absolute difference across matched years. For tearsheets plot a justified aggregate and the worst cohort over the actual comparison period. Close figures after writing them.
