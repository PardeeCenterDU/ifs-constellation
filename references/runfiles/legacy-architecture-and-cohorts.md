# IFs 190-Version Archive Reference: Bible Datasets, Legacy `.run` Geometry, Cohorts, and 21-Variable Schema

## 1. Directory & Canonical Master Dataset Architecture

- **Archive Base Directory**: `C:\Users\jonathan.moyer\OneDrive - University of Denver\IFs RUN files`
  - Contains `146` valid top-level `.run.db` SQLite/Parquet files (`IFsBase5.25.run.db` to `IFsBase8.74Bilateral.run.db`), `2` broken root `.run.db` stubs (`IFsBase6.08.run.db` and `ifsBase7.33.run.db`, recovered from `Barry Backup` below), `42` top-level legacy `.run` files (`IFsBase1.00.run` to `IFsBase7.43.run`), `42` companion `IFsBaseX.XX\` subfolders, and `Barry Backup.zip` (`~178 GB`; read entries directly in memory via Python `zipfile` without extracting to disk).
- **`Barry Backup` Recovery Paths (`2` Recovered Models -> `190 / 190` Complete)**:
  - **`v6.08` (`M024`, listed as `IFsBase6.08.run.db` in timeline)**: `Barry Backup\2008\Copy of IFs December 15, 2008 V6_08\RUNFILES\IFsBase.run` (`258.86 MB`) + `Code\FILL.BAS` (`filen = 706,866`, `96` years `2005..2100`, `183` countries). This exact `FILL.BAS` also decodes `IFsBase6.07.run`.
  - **`v7.33` (listed as `ifsBase7.33.run.db` in timeline)**: `Barry Backup\2018\IFs 7_33 Final April18  2018\RUNFILES\IFsBase.run` (`399.79 MB`) + `Code\FILL.BAS` (`filen = 1,218,649`, `86` years `2015..2100`, `186` countries; note the **double space** between `April18` and `2018`).
- **Results & Canonical Bible Directory**: `C:\Users\jonathan.moyer\OneDrive - University of Denver\IFs RUN files\Gemini Results`
  - **`ifs_epistemology_bible_all_runs_annual.parquet`** (`825.3 MB`, `3,146,048 rows x 83 cols`): Primary full-precision (`float64`) annual master covering `M000_HIST` (`Canonical_History`, `1960..2025`, `14,586` rows across 5 `Unit_Type`s including `Global_World`) and `M001`..`M190` (`Forecast_Run`, all 190 historical IFs base runs at annual resolution, `3,131,462` rows).
    - **20 Metadata Columns**: `['Model_ID', 'Record_Role', 'Filename', 'Version', 'Version_Numeric', 'Generation', 'Format', 'Pub_Date', 'Pub_Decimal_Yr', 'Date_Precision', 'BaseYr', 'Base_Lag_Yrs', 'Is_Full_Globe', 'Pov_Var', 'Unit_Type', 'Unit_Name', 'Era3_14Region', 'Gen1_10Region', 'Year', 'Horizon']`.
    - **63 Value Columns**: `21` raw `<VAR>` + `21` Method A `<VAR>_Rebased` + `21` matched-cohort `<VAR>_Hist`.
  - **`ifs_epistemology_bible_all_runs_annual.csv`** (`1,622.3 MB`): Formatted 4-decimal CSV twin of the Parquet Bible.
  - **`ifs_epistemology_bible_model_registry_190.csv`** (`190 rows`): Model-level manifest with verified `BaseYr`, `EndYr`, `N_Years`, `N_Sovereign`, `Is_Full_Globe`, and `Pov_Var`.
  - **`ifs_version_dates_timeline.csv`** (`190 rows`): Publication-date provenance catalog (note: when reading `ifs_version_dates_timeline.csv` directly, override `IFsBase4.13.run` `Base_Year` from `2000` to `1995` and `IFsBase1.90.run` `End_Year` from `2005` to `2035`, both already corrected in the Bible and `model_registry_190.csv`).
  - **`archive_country_lists_by_cohort.csv`** (`1,781 rows`): Maps `Cohort`, `Slot_1Based`, `Raw_Unit_Name`, `Is_Sovereign_Country`, and `Standardized_Canonical_Country` across all 14 named cohorts.
  - **`canonical_188_to_legacy_macro_regions_crosswalk.csv`**: Maps all 188 canonical sovereign countries to legacy macro-region boundaries.
  - **`canonical_historical_all_units_and_macro_regions_1960_2025.csv`** (`14,520 rows x 43 cols`): Annual historical baseline across `Sovereign_Country` (188), `MacroRegion_Era3_14` (14), `MacroRegion_Gen1_10` (10), and `MacroRegion_Gen1_8` (8). Always bind to the 21 unsuffixed base variable names (`GDP`, `GDPPCP`, `POVEXTREME`, `EDYRSAG25`) rather than diagnostic `_2017` or `_215` columns.

## 2. Verified Geometry of All 44 Binary / ASCII `.run` Models (42 Root + 2 `Barry Backup`)

| Timeline Filename | Era | Gen | BaseYr | EndYr | Years | Stride | Physical `filen` | `POP_Ptr` (1B) | `GDP_Ptr` (1B) | Cohort & Extraction Rule |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `IFsBase1.00.run` | 1 | 1 | 1980 | 2005 | 6 (5-yr) | 8 | 700 (ASCII) | 1 | 9 | `Cohort 01` (4,652-byte `IFSSMALL/RUNDAT1` parameter deck; `POP`-only forecast, 1980-only `GDP`) |
| `IFsBase1.90.run` | 2 | 1 | 1990 | 2035 | 46 | 10 | 2,310 | 1747 | 903 | `Cohort 02` (`106,260 = 46 * 2,310` exact, no pad float; first multi-var simulated output) |
| `IFsBase2.01.run` | 3 | 2 | 1992 | 2050 | 59 | 14 | 4,508 | 3144 | 1780 | `Cohort 03` (14 Era-3 regions; multi-year trajectory lock) |
| `IFsBase2.10.run` | 3 | 2 | 1992 | 2050 | 59 | 14 | **4,897** | 3533 | 1975 | `Cohort 03` (**True `filen = 4,897`** clean all 59y; `4,899` drifts!) |
| `IFsBase2.21.run` | 3 | 2 | 1992 | 2050 | 59 | 16 | 5,744 | 4081 | 2418 | `Cohort 03` (VB3 `R%` loop; trajectory lock) |
| `IFsBase3.03.run` | 3 | 3 | 1992 | 2050 | 59 | 20 | 8,487 | 5869 | 3454 | `Cohort 03` (14 active of 20 slots) |
| `IFsBase3.14.run` | 3 | 3 | 1992 | 2100 | 109 | 20 | 8,576 | 5917 | 3481 | `Cohort 03` (First build reaching 2100) |
| `IFsBase3.17.run` | 3 | 3 | 1995 | 2100 | 106 | 20 | 8,595 | 5936 | 3500 | `Cohort 03` (Lowercase parameters introduced) |
| `IFsBase3.18.run` | 3 | 3 | 1995 | 2100 | 106 | 20 | 8,595 | 5936 | 3500 | `Cohort 03` |
| `IFsBase4.10.run` | 4 | 4 | 1995 | 2100 | 106 | 19 | 10,572 | 7082 | 4368 | `Cohort 04` (`Is_Full_Globe=False`: 9 sov + 8 residuals) |
| `IFsBase4.11.run` | 4 | 4 | 1995 | 2100 | 106 | 69 | 67,125 | 47509 | 29357 | `Cohort 05` (`Is_Full_Globe=False`: 52 TERRA sov + 7 res) |
| `IFsBase4.13.run` | 4 | 4 | **1995** | 2100 | **106** | 163 | 343,990 | 236593 | 161214 | `Is_Full_Globe=False`: **True `BaseYr=1995`**, 141 sov |
| `IFsBase4.15.run` | 4 | 4 | 2000 | 2100 | 101 | 69 | 82,505 | 56212 | 36196 | `Cohort 06` (`Is_Full_Globe=False`: 60 CoVaTrA sov + 5 res) |
| `IFsBase4.30.run` | 4 | 4 | 2000 | 2100 | 101 | 69 | 94,117 | 63882 | 41928 | `Cohort 06` (`Is_Full_Globe=False`: 60 sov; Hawaii skipped) |
| `IFsBase4.38.run` | 4 | 4 | 2000 | 2100 | 101 | 69 | 94,395 | 64158 | 41928 | `Cohort 05` (`Is_Full_Globe=False`: 52 TERRA sov + 7 res) |
| `IFsBase5.07.run` | 5 | 5 | 2000 | 2020 | 21 | 166 | 396,005 | 274336 | 188098 | `Is_Full_Globe=False`: 131 sov (`2000..2020` NIC horizon) |
| `IFsBase5.22.run` | 5 | 5 | 2000 | 2100 | 101 | 184 | 479,206 | 334978 | 228340 | `Cohort 07` (`182` canonical sovereigns) |
| `IFsBase5.28.run` | 5 | 5 | 2000 | 2100 | 101 | 184 | 483,989 | 338658 | 230548 | `Cohort 07` (`182` sovereigns) |
| `IFsBase5.45.run` | 5 | 5 | 2000 | 2100 | 101 | **184** | 513,438 | 359953 | 245660 | **National 181/182 sov** (Ignore subfolder 220-slot `FILL.BAS`! NOT India-7!) |
| `IFsBase5.47.run` | 5 | 5 | 2000 | 2100 | 101 | 220 | 695,860 | 498145 | 340081 | `Cohort 08` (`181` sov + **7 India subregions -> `'India'`**) |
| `IFsBase6.01.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 703,785 | 506069 | 346685 | `Cohort 07` (`182` sovereigns) |
| `IFsBase6.07.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 706,866 | 509150 | 342505 | `Cohort 09` (`183` sov; decode via `V6_08\Code\FILL.BAS`) |
| `IFsBase6.08.run.db` | 5 | 6 | 2005 | 2100 | 96 | 220 | 706,866 | 509150 | 342505 | `Cohort 09` (`183` sov; **from `Barry Backup\2008\...\V6_08`**) |
| `IFsBase6.12.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 717,651 | 519055 | 343607 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.14.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 725,814 | 527218 | 344051 | `Cohort 09` (`183` sov; no `FILL.BAS`, trajectory lock) |
| `IFsBase6.26.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 763,677 | 563541 | 348237 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.32.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 764,346 | 565308 | 348460 | `Cohort 09` (`183` sovereigns; PPHP Vol. 3 Health) |
| `IFsBase6.37.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 765,889 | 566631 | 348020 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.41.run` | 5 | 6 | 2005 | 2100 | 96 | 220 | 785,516 | 584051 | 348460 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.51.run` | 5 | 6 | 2010 | 2100 | 91 | 220 | 803,047 | 597612 | 348025 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.58.run` | 5 | 6 | 2010 | 2100 | 91 | 220 | 822,444 | 615451 | 348699 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.63.run` | 5 | 6 | 2010 | 2100 | 91 | 220 | 822,444 | 615451 | 348699 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.68.run` | 5 | 6 | 2010 | 2100 | 91 | 220 | 829,710 | 622717 | 349585 | `Cohort 09` (`183` sovereigns) |
| `IFsBase6.72.run` | 5 | 6 | 2010 | 2100 | 91 | 220 | 842,933 | 628009 | 352451 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.03.run` | 5 | 7 | 2010 | 2100 | 91 | 220 | 859,197 | 642731 | 360587 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.05.run` | 5 | 7 | 2010 | 2100 | 91 | 225 | 898,994 | 674238 | 374627 | `Cohort 11` (`185` sov + **9 SA provinces -> `'South Africa'`**) |
| `IFsBase7.08.run` | 5 | 7 | 2010 | 2100 | 91 | 225 | 927,449 | 696391 | 376427 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.15.run` | 5 | 7 | 2010 | 2100 | 91 | 255 | 1,143,339 | 856001 | 468407 | `Cohort 10` (`186` sov; `CLPC` becomes 2D `zZHold=4`) |
| `IFsBase7.16.run` | 5 | 7 | 2010 | 2100 | 91 | 255 | 1,143,339 | 856001 | 468407 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.26.run` | 5 | 7 | 2014 | 2100 | 87 | 255 | 1,177,518 | 887630 | 489576 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.32_Uganda.run` | 5 | 7 | 2015 | 2100 | 86 | 310 | 1,631,621 | 1222519 | 684432 | `Cohort 12` (`185` sov + **116 `UG-*` districts -> `'Uganda'`**) |
| `ifsBase7.33.run.db` | 5 | 7 | 2015 | 2100 | 86 | 255 | 1,218,649 | 918302 | 500829 | `Cohort 10` (`186` sov; **from `Barry Backup\2018\...\7_33`**) |
| `IFsBase7.34_IP6.run` | 5 | 7 | 2015 | 2100 | 86 | 255 | 1,257,687 | 951473 | 501339 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.34.run` | 5 | 7 | 2015 | 2100 | 86 | 255 | 1,257,687 | 951473 | 501339 | `Cohort 10` (`186` sovereigns) |
| `IFsBase7.43.run` | 5 | 7 | 2015 | 2100 | 86 | 255 | 1,288,281 | 976967 | 504909 | `Cohort 10` (`186` sovereigns) |

## 2A. Forensic Audit of `IFsBase1.00.run` (`M001`, `IFSSMALL / RUNDAT1`) & Hughes (1981, 2002) Lineage

- **Bit-Exact Provenance**: `IFsBase1.00.run` (`4,652` bytes, `700` numeric tokens + DOS EOF `\x1a`) is bit-identical to `Barry Backup/2000 and Earlier/IFs Very Old Versions/IFSSMALL/RUNDAT1` inside `Barry Backup.zip`. Companion `IFSSMALL` contains `RUNDAT2` (`4,635` bytes), `RUNDAT3` (`4,668` bytes), `STUDENTA`/`STUDENTB` (`4,736` bytes each, dated `1985-11-05` and `1992-05-29`), and DOS boot/install files (`AUTOEXEC.BAT` `1985-08-05`, `INSTALL.BAT` `1985-07-22`, `CONFIG.JR` for IBM PCjr, `CONFIGUR.BAT`, `GRAPHICS.COM`, `SCREEN.TIT`). No `.BAS` source code or executable is present in `IFSSMALL`.
- **Internal Structure (Parameter Deck, Not Simulated Output)**:
  - Lines `001–008`: 1980 `POP` (millions) across 8 regions (`USA 222.5`, `Other Developed 675.9`, `USSR/E. Europe 378.3`, `Latin America 328.1`, `OPEC 337.8`, `Sub-Saharan Africa 379.4`, `South & East Asia 1126.7`, `China 975.0`; World = `4423.7`).
  - Lines `009–016`: 1980 `GNP`/`GDP` (billions; World = `10687.7`). No post-1980 `GDP` or `GDPPC` forecasts exist in the file.
  - Lines `017–136`: 15 additional 1980 base-year initializer vectors (`15 x 8 = 120`).
  - Lines `137–664`: 11 exogenous parameter schedules across **6 five-year steps (`1980, 1985, 1990, 1995, 2000, 2005`)** x 8 regions (`11 x 48 = 528`). Lines `185–232` hold exogenous annual population growth rates (%), which compound 1980 `POP` to reproduce Stage 1 Bible `M001` `POP` to `<= 0.000185M`.
  - Lines `665–700`: 4 global 6-step series (`24`), 8 regional constants (`0.5`), and 4 global scalars (`2, 2, 6, 0.7` in `RUNDAT1`).
- **Stage 1 Bible `M001` Caveats**: `M001` is strictly a **`POP`-only forecast** (`GDP` and `GDPPC` are 1980 base-year only; all other 18 Bible variables including `TFR`, `INFMOR`, and `LIFEXP` are `NaN`). In addition, `M001` contains **7 years** (`1980, 1985, 1990, 1992, 1995, 2000, 2005`), where **`1992` is a synthetic interpolation** not present in `RUNDAT1`.
- **Historical Lineage (Hughes 1981 ISA & Hughes 2002 UNESCO EOLSS)**:
  - Under Hughes's (2002) taxonomy, **First Generation (1980)** was the full mainframe FORTRAN IV model (base year `1975`, 1-year step, 10 regions, >2,000 variables, full 5-year cohort-component population model with endogenous fertility/mortality/`LIFEXP`, distributed by CONDUIT; documented in Hughes 1981 ISA). That 1980 mainframe model is **not** in the digital run-file archive.
  - **Second Generation (1985)** was the simplified IBM/DOS microcomputer port (`IFSSMALL` / `IFsBase1.00.run`, 8 regions, 1980 base year, 5-year steps to 2005, exogenous POP growth rates). Although labeled `Generation 1` in the Epistemology Bible registry (as the earliest archived digital file), it is historically Hughes's **1985 second-generation simplified microcomputer version**.
  - `IFsBase1.90.run` (`IFS90`, `1990–2035`) is the first archived run with multi-variable simulated outputs.

## 3. Exact Region Names Across Legacy & Replicated Macro-Region Schemes

- **`MacroRegion_Gen1_8` (`8` units, native in `v1.00`)**: `['Africa', 'Asia (Other)', 'China', 'Latin America', 'OPEC', 'Other Developed', 'USA', 'USSR/E. Europe']`.
- **`MacroRegion_Gen1_10` (`10` units, native in `v1.90` & replicated on `v5.22`-`v8.74`)**: `['AFRICA', 'CHINA', 'EC', 'JAPAN', 'LAM', 'OPEC', 'RDEV', 'RUS', 'SASIA', 'USA']`.
- **`MacroRegion_Era3_14` (`14` units, native in `v2.01`-`v3.18` & replicated on `v5.22`-`v8.74`)**: `['Africa', 'Canada', 'China', 'EU', 'India', 'Japan', 'LatAm', 'Mexico', 'OPEC', 'OthAsia', 'Other', 'RestDev', 'Russia', 'USA']`.

## 4. The 21 Forecast Variables, Aggregation Rules, Method A Rebasing, and Physical Bounds

*(Note: For Epistemology paper primary reporting, evaluate economic mass via `GDP` [MER] and living standards via `GDPPCP` [PPP], keeping `GDPP` and `GDPPC` strictly to compute `GDPPCP = sum(GDPP)/sum(POP)` and `GDPPC = sum(GDP)/sum(POP)`).*

| # | Variable | `.run.db` Sig | Legacy `FILL.BAS` Slice | Spatial Roll-Up | Method A Rebasing Rule (`t0 = BaseYr`) | Physical Clip Bounds |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- |
| 1 | `POP` | `0,1` | 1D `POP` | `SUM` (`85%` cov) | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.0, 1e12]` |
| 2 | `TFR` | `0,1` | 1D `TFR` | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.4, 10.0]` |
| 3 | `INFMOR` | `0,1` | 1D `INFMOR` | `POP`-weighted | **Multiplicative (All Scales)**: `H(t0) * [F(t)/F(t0)]` | `[0.03, 1000.0]` |
| 4 | `LIFEXP` | `0,1,23` (`Seq 3`) | 1D (`Gen 1-4`); 2D `k=3` (`Gen 5+`) | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[15.0, 110.0]` |
| 5 | `POPURBAN` | `0,1` | 1D `POPURBAN` | `SUM` (`85%` cov) | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.0, 1e12]` |
| 6 | `GDP` | `0,1` | 1D `GDP` (`GNP` in `v1.00`) | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 7 | `GDPP` | `0,1` | 1D `GDPP` | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 8 | `GDPPC` | `0,1` | 1D `GDPPC` | `sum(GDP)/sum(POP)` | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 9 | `GDPPCP` | `0,1` | 1D `GDPPCP` | `sum(GDPP)/sum(POP)` | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 10 | `C` | `0,1` | 1D `C` | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 11 | `I` | `0,1` | 1D `I` | `SUM` (`85%` cov) | Multiplicative (`F(t0)>1e-6 & H(t0)>=0`, else Add) | **`[-1e9, 1e9]`** (neg valid!) |
| 12 | `GOVCON` | `0,1` | 1D `GOVCON` (`G` early) | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 13 | `X` | `0,1` | 1D `X` | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 14 | `M` | `0,1` | 1D `M` | `SUM` (`85%` cov) | Multiplicative: `H(t0) * [F(t)/F(t0)]` | `[0.0, 1e12]` |
| 15 | `EDYRSAG25` | `0,1,23` (`Seq 3`) | 2D `k=3` (`Gen 4+`) | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.01, 20.0]` |
| 16 | `GINIDOM` | `0,1` | 1D `GINIDOM` (`0..1`) | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.15, 1.0]` |
| 17 | `POVEXTREME`| `0,1` (`INCOMELT215LN` 1st!) | 1D `INCOMELT*` | `SUM` (`85%` cov) | Mult if `F(t0)>=0.05` else Add; cap `<= POP_Rebased` | `[0.0, POP_Rebased]` |
| 18 | `CLPC` | `0,1` / `0,1,48` (`Seq 4`) | 1D (`Gen 1-6`, `*1000` in `v1.90`); 2D `k=4` (`v7.15+`) | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.0, 1e12]` |
| 19 | `MALNPOPP` | `0,1` | 1D `MALNPOPP` | `POP`-weighted | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.0, 100.0]` |
| 20 | `ENDEM` | `0,1` | 1D `ENDEM` | `SUM` (`85%` cov) | Additive: `H(t0) + [F(t) - F(t0)]` | **`[-1e9, 1e9]`** (neg valid!) |
| 21 | `CARANN` | `0,1` | 1D `CARANN` | `SUM` (`85%` cov) | Additive: `H(t0) + [F(t) - F(t0)]` | `[0.0, 1e12]` |

## 5. Generational Color Palette Standard (`GENERATION_STYLES`)

```python
GENERATION_STYLES = {
    1: ("Gen 1 (1.xx: 1985-1992, v1.00-v1.90)", "#e41a1c", 1.85, 0.92, 9),
    2: ("Gen 2 (2.xx: 1995-1996, v2.01-v2.21)", "#ff7f00", 1.65, 0.88, 8),
    3: ("Gen 3 (3.xx: 1996-1999, v3.03-v3.18)", "#2ca02c", 1.50, 0.82, 7),
    4: ("Gen 4 (4.xx: 2001-2003, v4.10-v4.38)", "#984ea3", 1.35, 0.72, 6),
    5: ("Gen 5 (5.xx: 2004-2008, v5.07-v5.47)", "#377eb8", 1.15, 0.50, 5),
    6: ("Gen 6 (6.xx: 2008-2013, v6.01-v6.72)", "#00acc1", 1.00, 0.40, 4),
    7: ("Gen 7 (7.xx: 2014-2023, v7.03-v7.97)", "#00897b", 0.85, 0.25, 3),
    8: ("Gen 8 (8.xx: 2023-2026, v8.00-v8.74)", "#283593", 0.95, 0.30, 4),
}
```
