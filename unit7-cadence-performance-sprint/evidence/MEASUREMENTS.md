# Observed Evidence (one run per query)

| Report | Before | After | Notes |
|---|---:|---:|---|
| A | 396.421 ms | 74.352 ms (top-level plan node) | Original 41-line CSV exported; after 30-line plan seen in screenshot, full text not yet exported. |
| B | 802.406 ms (top-level plan node) | 596.748 ms (top-level plan node) | Before/after screenshots seen, raw plan text not yet exported. |

**Provenance:** `load_data_unit7_scaleup.sql` ran on a reconstructed compatible baseline, not the original unavailable instructor Unit 4 DDL/data. The resulting database has 3,000,000 plays, 50,001 accounts/listeners, and 27 songs. Timings are machine- and cache-dependent. One measurement each does not prove stable speedup.

**Outstanding evidence:** Export `report_a/after_plan.txt`, `report_b/before_plan.txt`, and `report_b/after_plan.txt`. Screenshot measurements are not replacements for a raw execution plan.
