# Rationale & Recommendations

## Changes Considered
- Add index on `traveler(traveler_name)` to support high-frequency lookups (Q3).
- Consider composite index on `trip_plan(accommodation_id, transportation_id)` to aid joins (Q1, Q4, Q5).
- Add index on `accommodation(accommodation_id)` to support joins (Q1, Q4, Q5).

## Implemented
- `idx_traveler_name` on `traveler(traveler_name)`
- `idx_accommodation_id` on `accommodation(accommodation_id)`

## Why we stopped here
- Dataset is small; more indexes can slow inserts/updates with little read benefit.
- Q2 runs ~1/day; indexing specifically for that aggregation is unnecessary given low frequency.

## Takeaways
- High-frequency lookups benefit most from targeted indexing (Q3).
- For small tables, Postgres may still choose seq scans; join-heavy queries (Q4/Q5) showed minimal change.
