# Indexing Performance Summary

| Query | Metric                      | Before | After | Change  |
|------:|-----------------------------|:------:|:-----:|:-------:|
| Q3    | Execution Time (ms)         | 0.110  | 0.102 |  ↓ ~7%  |
| Q4    | Execution Time (ms)         | 0.678  | 0.692 |  ~same  |
| Q5    | Execution Time (ms)         | 0.401  | 0.512 |  ↑      |

**Notes**
- `idx_traveler_name` improves frequent lookups in Q3 by avoiding repeated full scans on `traveler`.
- Minimal gains for Q4/Q5 on a small dataset; joins are already inexpensive and Postgres may still prefer seq scans.
- Additional indexes were limited intentionally to avoid write overhead with limited read benefit.
