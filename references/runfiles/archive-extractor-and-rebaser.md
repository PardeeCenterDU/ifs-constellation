# Reference Production Code: `.run.db` Snappy Decoder, Legacy `.run` Extractor, and Method A Rebaser

This pure-Markdown reference replaces legacy `.py` skill attachments so the skill loads natively in Gemini Chat while providing copy-ready, verified Python building blocks (`<= 68` chars per line).

## 1. OneDrive-Safe Output Writers

```python
import io
import os
import time


def safe_savefig(fig, filepath, dpi=300, bbox_inches="tight"):
    ext = os.path.splitext(filepath)[1].lower().lstrip(".")
    buf = io.BytesIO()
    fig.savefig(buf, format=ext, dpi=dpi, bbox_inches=bbox_inches)
    data = buf.getvalue()
    buf.close()
    for _ in range(3):
        try:
            if os.path.exists(filepath):
                os.remove(filepath)
            with open(filepath, "wb") as f:
                f.write(data)
            return filepath
        except OSError:
            time.sleep(0.35)
    stem, ext_dot = os.path.splitext(filepath)
    alt = f"{stem}_new{ext_dot}"
    with open(alt, "wb") as f:
        f.write(data)
    return alt


def safe_to_csv(df, filepath, float_format="%.4f"):
    for _ in range(3):
        try:
            df.to_csv(
                filepath, index=False, float_format=float_format
            )
            return filepath
        except OSError:
            time.sleep(0.35)
    stem, ext_dot = os.path.splitext(filepath)
    alt = f"{stem}_updated{ext_dot}"
    df.to_csv(alt, index=False, float_format=float_format)
    return alt
```

## 2. Pure-RAM `.run.db` `Parquet.Net` Snappy Page Decoder (2D, 3D `Total`, & Dyadic)

```python
import io
import sqlite3
import fastparquet
import numpy as np
import pandas as pd

snappy_dec = fastparquet.compression.decompressions["SNAPPY"]
POV_CANDS = [
    "INCOMELT215LN", "INCOMELT190LN",
    "INCOMELT125LN2005", "INCOMELT125LN", "INCOMELT1LN",
]


def read_varint(buf, pos):
    v = 0
    sh = 0
    while True:
        b = buf[pos]
        pos += 1
        v |= (b & 0x7F) << sh
        if not (b & 0x80):
            break
        sh += 7
    return ((v >> 1) ^ -(v & 1)), pos


def decode_parquet_net_blob(raw_b):
    pf = fastparquet.ParquetFile(io.BytesIO(raw_b))
    out_cols = {c: [] for c in pf.columns}
    for rg in pf.fmd.row_groups:
        for col in rg.columns:
            md = col.meta_data
            cname = md.path_in_schema[0]
            pos = md.data_page_offset
            end = pos + md.total_compressed_size
            while pos < end:
                hdr_end = raw_b.find(b"\x00\x00", pos + 10, pos + 45)
                data_start = hdr_end + 2
                p = pos
                vals_3 = []
                for _ in range(3):
                    p += 1
                    val, p = read_varint(raw_b, p)
                    vals_3.append(val)
                comp_sz = vals_3[2]
                payload = raw_b[data_start: data_start + comp_sz]
                dec = (
                    bytes(snappy_dec(payload))
                    if md.codec == 1 else payload
                )
                n_page, _ = read_varint(raw_b, p + 2)
                if cname != "v":
                    rem = len(dec) - 7
                    dt = np.int16 if rem == n_page * 2 else np.int32
                    isz = np.dtype(dt).itemsize
                    arr = np.frombuffer(
                        dec[len(dec) - n_page * isz:], dtype=dt
                    )
                else:
                    if len(dec) < n_page * 4:
                        arr = np.full(
                            n_page, np.nan, dtype=np.float32
                        )
                    else:
                        arr = np.frombuffer(
                            dec[len(dec) - n_page * 4:],
                            dtype=np.float32,
                        )
                out_cols[cname].append(arr)
                pos = data_start + comp_sz
    return {k: np.concatenate(v) for k, v in out_cols.items()}


def extract_rundb_monadic_or_3d_total(fpath, var_list, b_yr, name_map):
    conn = sqlite3.connect(f"file:{fpath}?mode=ro", uri=True)
    cur = conn.cursor()
    cur.execute("SELECT DimensionId, Seq, Name FROM ifs_dim_bucket;")
    bks = cur.fetchall()
    t_map = {
        s: int(nm) for d, s, nm in bks if d == 0 and str(nm).isdigit()
    }
    r_map = {s: str(nm).strip() for d, s, nm in bks if d == 1}
    tot_seq = {
        d: s for d, s, nm in bks
        if d not in (0, 1) and str(nm).strip().lower() == "total"
    }
    cur.execute(
        "SELECT VariableName, Seq, DimensionId FROM ifs_var_dim "
        "ORDER BY VariableName, Seq;"
    )
    vdims = {}
    for vn, sq, did in cur.fetchall():
        vdims.setdefault(str(vn).upper(), []).append(did)
    cur.execute("SELECT Name FROM ifs_var;")
    avail_up = {str(r[0]).upper(): r[0] for r in cur.fetchall()}

    pov_used = next((c for c in POV_CANDS if c in avail_up), None)
    if pov_used is None and "POVEXTREME" in avail_up:
        pov_used = "POVEXTREME"

    series_out = {}
    for v in var_list:
        src_up = pov_used if v == "POVEXTREME" else v.upper()
        if not src_up or src_up not in avail_up:
            continue
        cur.execute(
            "SELECT Data FROM ifs_var_blob WHERE VariableName=?;",
            (avail_up[src_up],),
        )
        brow = cur.fetchone()
        if not brow or not brow[0]:
            continue
        dec = decode_parquet_net_blob(brow[0])
        if len(dec.get("v", [])) == 0 or np.isnan(dec["v"]).all():
            continue
        d_list = vdims.get(src_up, [0, 1])
        mask = np.ones(len(dec["v"]), dtype=bool)
        for d_id in d_list:
            if d_id not in (0, 1):
                dc_s = str(d_id)
                if dc_s in dec and d_id in tot_seq:
                    mask &= (dec[dc_s] == tot_seq[d_id])
        t_col = "0" if "0" in dec else str(d_list[0])
        r_col = "1" if "1" in dec else str(d_list[1])
        yrs_a = np.array(
            [t_map.get(int(x), -1) for x in dec[t_col][mask]],
            dtype=np.int32,
        )
        std_u = [
            name_map.get(r_map.get(int(x), ""), "")
            for x in dec[r_col][mask]
        ]
        keep = np.array(
            [(y >= b_yr) and (u != "") for y, u in zip(yrs_a, std_u)],
            dtype=bool,
        )
        if keep.any():
            series_out[v] = pd.DataFrame({
                "Unit_Name": [u for u, k in zip(std_u, keep) if k],
                "Year": yrs_a[keep],
                v: dec["v"][mask][keep].astype(np.float64),
            }).drop_duplicates(["Unit_Name", "Year"])
    conn.close()
    return series_out, pov_used
```

## 3. Legacy `FILL.BAS` Parser (1D `ZHold` & 2D `psz`)

```python
import re

PAT_1D = re.compile(
    r"N\(\s*ZHold\s*\+\s*(\d+)\s*\)\s*=\s*([A-Za-z0-9_]+)\(\s*ZHold\s*\)",
    re.IGNORECASE,
)
PAT_2D = re.compile(
    r"N\(\s*psz\s*\+\s*(\d+)\s*\)\s*=\s*([A-Za-z0-9_]+)"
    r"\(\s*ZHold\s*,\s*zZHold\s*\)",
    re.IGNORECASE,
)
PAT_NR = re.compile(r"for\s+ZHold\s*=\s*1\s+to\s+(\d+)", re.IGNORECASE)


def parse_fill_ptrs(fill_path, var_list):
    txt = open(fill_path, "r", errors="replace").read()
    nr_m = PAT_NR.search(txt)
    nr = int(nr_m.group(1)) if nr_m else 0
    m1 = {vn.upper(): int(off) for off, vn in PAT_1D.findall(txt)}
    m2 = {vn.upper(): int(off) for off, vn in PAT_2D.findall(txt)}
    ptrs = {}
    pov_used = "NONE"
    for pc in POV_CANDS:
        if pc in m1:
            pov_used = pc
            ptrs["POVEXTREME"] = m1[pc]
            break
    for v in var_list:
        if v == "POVEXTREME":
            continue
        vu = v.upper()
        if vu in m1:
            ptrs[v] = m1[vu]
        elif vu in m2:
            mult = 4 if vu == "CLPC" else 3
            ptrs[v] = m2[vu] + mult * nr
    return nr, ptrs, pov_used
```

## 4. Vectorized Spatial Aggregation (85% Coverage Guard) & Method A Rebasing

```python
EXT_SUM = [
    "POP", "POPURBAN", "GDP", "GDPP", "C", "I",
    "GOVCON", "X", "M", "POVEXTREME", "ENDEM", "CARANN",
]
INT_POP = [
    "TFR", "INFMOR", "LIFEXP", "EDYRSAG25",
    "GINIDOM", "CLPC", "MALNPOPP",
]
MULT_VARS = {
    "GDP", "GDPP", "GDPPC", "GDPPCP",
    "C", "I", "GOVCON", "X", "M", "INFMOR",
}
BOUNDS = {
    "MALNPOPP": (0.0, 100.0),
    "GINIDOM": (0.15, 1.0),
    "INFMOR": (0.03, 1000.0),
    "TFR": (0.4, 10.0),
    "LIFEXP": (15.0, 110.0),
    "EDYRSAG25": (0.01, 20.0),
    "ENDEM": (-1e9, 1e9),
    "I": (-1e9, 1e9),
}


def agg_group_panel(df_in, grp_cols, ut_val, un_col=None):
    w = df_in["POP"].where(df_in["POP"] > 0, np.nan).to_numpy()
    work = df_in[grp_cols].copy()
    work["_w_tot"] = np.where(np.isfinite(w), w, 0.0)
    for v in EXT_SUM:
        arr = df_in[v].to_numpy(dtype=np.float64)
        work[v] = arr
        work[f"_w_{v}"] = np.where(
            np.isfinite(arr) & np.isfinite(w), w, 0.0
        )
    for v in INT_POP:
        arr = df_in[v].to_numpy(dtype=np.float64)
        ok = np.isfinite(arr) & np.isfinite(w)
        work[f"_n_{v}"] = np.where(ok, arr * w, np.nan)
        work[f"_d_{v}"] = np.where(ok, w, np.nan)

    g = work.groupby(grp_cols, sort=False, as_index=False).sum(
        min_count=1
    )
    out = g[grp_cols].copy()
    w_tot = g["_w_tot"].to_numpy(dtype=np.float64)
    for v in EXT_SUM:
        s_v = g[v].to_numpy(dtype=np.float64)
        w_v = g[f"_w_{v}"].to_numpy(dtype=np.float64)
        cov_ok = (w_tot > 0) & (w_v >= 0.85 * w_tot)
        out[v] = np.where(cov_ok, s_v, np.nan)
    pop_s = out["POP"].to_numpy(dtype=np.float64)
    out["GDPPCP"] = np.where(
        pop_s > 0, out["GDPP"].to_numpy() / pop_s, np.nan
    )
    out["GDPPC"] = np.where(
        pop_s > 0, out["GDP"].to_numpy() / pop_s, np.nan
    )
    for v in INT_POP:
        num = g[f"_n_{v}"].to_numpy(dtype=np.float64)
        den = g[f"_d_{v}"].to_numpy(dtype=np.float64)
        out[v] = np.where(den > 0, num / den, np.nan)
    out["Unit_Type"] = ut_val
    if un_col is None:
        out["Unit_Name"] = "World"
    else:
        out = out.rename(columns={un_col: "Unit_Name"})
    return out


def apply_method_a_rebasing(df_joined, var_list):
    t0_rows = df_joined[df_joined["Year"] == df_joined["BaseYr"]][
        ["Filename", "Unit_Type", "Unit_Name"]
        + var_list
        + [f"{v}_Hist" for v in var_list]
    ].drop_duplicates(["Filename", "Unit_Type", "Unit_Name"])
    t0_ren = {v: f"_F0_{v}" for v in var_list}
    t0_ren.update({f"{v}_Hist": f"_H0_{v}" for v in var_list})
    df_joined = df_joined.merge(
        t0_rows.rename(columns=t0_ren),
        on=["Filename", "Unit_Type", "Unit_Name"],
        how="left",
    )
    for v in var_list:
        fv = df_joined[v].to_numpy(dtype=np.float64)
        f0 = df_joined[f"_F0_{v}"].to_numpy(dtype=np.float64)
        h0 = df_joined[f"_H0_{v}"].to_numpy(dtype=np.float64)
        both_ok = np.isfinite(fv) & np.isfinite(f0) & np.isfinite(h0)
        if v in MULT_VARS:
            pos_ok = both_ok & (f0 > 1e-6) & (h0 >= 0.0)
            reb = np.where(
                pos_ok, h0 * (fv / np.maximum(f0, 1e-6)), h0 + (fv - f0)
            )
        elif v == "POVEXTREME":
            pos_ok = both_ok & (f0 >= 0.05) & (h0 >= 0.0)
            reb = np.where(
                pos_ok, h0 * (fv / np.maximum(f0, 1e-3)), h0 + (fv - f0)
            )
        else:
            reb = h0 + (fv - f0)
        reb = np.where(both_ok, reb, fv)
        lo, hi = BOUNDS.get(v, (0.0, 1e12))
        reb = np.where(np.isfinite(reb), np.clip(reb, lo, hi), np.nan)
        if v == "POVEXTREME" and "POP_Rebased" in df_joined.columns:
            pop_r = df_joined["POP_Rebased"].to_numpy(dtype=np.float64)
            reb = np.where(
                np.isfinite(reb) & np.isfinite(pop_r),
                np.minimum(reb, pop_r),
                reb,
            )
        df_joined[f"{v}_Rebased"] = reb
        df_joined.drop(columns=[f"_F0_{v}", f"_H0_{v}"], inplace=True)
    return df_joined
```

## 5. Geographic Coverage Parity & Matched-Cohort Gate (All Issue Areas)

Never join external country datasets (WDI, IMF, UN, FAO, IEA) on raw English country strings, and never compare a partial-country forecast aggregate against a 100% external world total. Always map external ISO3 codes via `SeriesPopulation` (`FIPS_CODE`) and aggregate forecast and history strictly over their exact shared country intersection (`U_model ∩ U_hist`).

```python
import urllib.request

PUNCT_MAP_188 = {
    "Congo, Dem. Republic of the": "Congo; Dem. Republic of the",
    "Korea, Dem. People's Republic": "Korea; Dem. People's Republic",
    "Korea, Republic of": "Korea; Republic of",
    "Macedonia, North": "Macedonia; North",
    "Moldova, Republic of": "Moldova; Republic of",
    "Sahrawi Arab Democratic Republic": "Sahrawi Arab Dem Rep",
    "Venezuela, Bolivarian Republic": "Venezuela; Bolivarian Republic",
}


def load_iso3_to_canonical_map(hist_db_path):
    uri = f"file:{urllib.request.pathname2url(hist_db_path)}?mode=ro"
    con = sqlite3.connect(uri, uri=True)
    df = pd.read_sql_query(
        "SELECT DISTINCT [Country], [FIPS_CODE] FROM [SeriesPopulation]",
        con,
    )
    con.close()
    df["Canonical_Country"] = (
        df["Country"].replace(PUNCT_MAP_188).str.strip()
    )
    df["ISO3"] = df["FIPS_CODE"].astype(str).str.upper().str.strip()
    return dict(zip(df["ISO3"], df["Canonical_Country"]))


def compute_matched_global(
    fcst_cty, hist_cty, var, agg_rule="SUM", w_col="POP_Hist"
):
    """Aggregate forecast & history strictly over shared (Unit_Name, Year).

    fcst_cty cols: ['Model_ID', 'BaseYr', 'Unit_Name', 'Year', var]
    hist_cty cols: ['Unit_Name', 'Year', var, w_col] (canonical 188 names)
    """
    m = fcst_cty.merge(
        hist_cty.rename(columns={var: "_H_val"}),
        on=["Unit_Name", "Year"],
        how="inner",
    )
    m = m.dropna(subset=[var, "_H_val"])
    if agg_rule == "SUM":
        out = m.groupby(["Model_ID", "BaseYr", "Year"], as_index=False).agg(
            F_Matched=(var, "sum"),
            H_Matched=("_H_val", "sum"),
            N_Units_Matched=("Unit_Name", "nunique"),
        )
    else:
        m = m.dropna(subset=[w_col])
        m["_fw"] = m[var] * m[w_col]
        m["_hw"] = m["_H_val"] * m[w_col]
        g = m.groupby(["Model_ID", "BaseYr", "Year"], as_index=False).agg(
            _fn=("_fw", "sum"),
            _hn=("_hw", "sum"),
            _wd=(w_col, "sum"),
            N_Units_Matched=("Unit_Name", "nunique"),
        )
        g["F_Matched"] = np.where(g["_wd"] > 0, g["_fn"] / g["_wd"], np.nan)
        g["H_Matched"] = np.where(g["_wd"] > 0, g["_hn"] / g["_wd"], np.nan)
        out = g[
            ["Model_ID", "BaseYr", "Year", "F_Matched", "H_Matched",
             "N_Units_Matched"]
        ]
    # Attach POP coverage share of 188-country world at BaseYr
    wld_pop = hist_cty.groupby("Year")[w_col].sum().to_dict()
    m_pop = m.groupby(["Model_ID", "Year"])[w_col].sum().reset_index()
    m_pop["POP_Cov_Pct"] = 100.0 * m_pop[w_col] / m_pop["Year"].map(wld_pop)
    return out.merge(
        m_pop[["Model_ID", "Year", "POP_Cov_Pct"]],
        on=["Model_ID", "Year"],
        how="left",
    )
```
