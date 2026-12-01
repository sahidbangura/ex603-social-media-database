# EX603 Unit 7 — Cadence Performance Sprint

**Student:** Sahid Bangura  
**Participation:** Solo  
**Database:** PostgreSQL 18, `ex603_unit7_cadence`

## Important data limitation
The provided `load_data_unit7_scaleup.sql` ran against a reconstructed compatible baseline because the instructor's original `music_streaming_DDL_unit4.sql` and `load_data_music_streaming_unit4.sql` were not available. The reconstructed database contains **3,000,000 plays, 50,001 accounts, 50,001 listeners, 27 songs**. Results may differ from the official course dataset.

## Report A
The original query plan is `report_a/before_plan.txt`: execution time **396.421 ms**, with a parallel sequential scan on `plays`. After creating `idx_plays_user_played_at` on `(user_id, played_at)`, the optimized screenshot shows top-level actual time **74.352 ms**. This is an approximately **81.2%** reduction in a single run. The full optimized text plan has not yet been exported.

## Report B
Replacing `DATE(p.played_at) BETWEEN '2025-12-01' AND '2025-12-31'` with a half-open timestamp range reduced the top-level time from **802.406 ms** to **596.748 ms** in the recorded runs (about **25.6%**). Results may vary with cache state. Full raw before and after plans still need to be exported.

## Repository contents
- `report_a/before_plan.txt` — original actual PostgreSQL plan
- `report_a/fix.sql` — composite index and original report query
- `report_b/before.sql` and `report_b/fix.sql` — original and optimized SQL
- `indexes.sql` — retained index definitions and reasoning
- `schema_recommendation.md` — region design decision
- `blackboard_reflection.md` — one-paragraph course reflection
- `evidence/MEASUREMENTS.md` — measured timings and limitations
- `report_c_bonus/README.md` — optional bonus not attempted

## Still outstanding
- Export and upload the complete `report_a/after_plan.txt`, `report_b/before_plan.txt`, and `report_b/after_plan.txt`. The recorded screenshots exist locally but are not uploaded in this GitHub folder.
- Review the instructor's requirement for a **new individual repository**. This Unit 7 folder is hosted in an existing individual EX603 repository because the connected GitHub tool does not support creating repositories. 
