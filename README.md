# Traveler Trip Data — SQL Analysis (INFO 430)

SQL analysis project built on PostgreSQL to explore a multi-table travel dataset:
costs per trip, destination popularity, traveler lookups, and accommodation trends.
Includes query set, workload frequency plan, and reproducible scripts.

## Stack
- PostgreSQL
- SQL (joins, aggregations, lookups)
- (Class infra) Google Cloud for hosting

## What’s inside
- `sql/`: atomic queries
- `workload/`: frequency plan + workload simulation
- `schema/`: ERD and notes
- `reports/`: class milestone PDF(s)
- `env/`: local setup notes

## Key queries
- **Top spend on a single trip**: multi-table join to compute `accommodation + transportation` and rank by total
- **Top 5 destinations**: aggregation by `destination`
- **Traveler ID lookup**: parameterized lookup by name
- **Average total cost**: aggregate average across trips
- **Most common accommodation type**: group + rank by count

## How to run
```bash
psql -d traveler_db -f sql/01_top_spend_single_trip.sql
psql -d traveler_db -f sql/02_top5_destinations.sql
# Parameterized example (in psql):
\set name 'Kim Nguyen'
\i sql/03_lookup_traveler_id.sql
```

## Workload simulation
See `workload/frequency-plan.md` and `workload/workload-simulation.sql` for examples of
expected frequencies (e.g., high-frequency lookups vs. lower-frequency analytics).

## Notes
- Original course deployment ran on Google Cloud (class environment).
- Data not included due to course policies; scripts are reproducible against compatible schema.
## Indexing & Performance Artifacts
- `sql/create_indexes.sql` — indexes implemented for workload
- `workload/explain-analyze/` — before/after EXPLAIN ANALYZE plans
- `reports/performance-summary.md` — timing deltas and notes
- `reports/rationale-and-recs.md` — index rationale and trade-offs
