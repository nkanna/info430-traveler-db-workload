-- Workload simulation examples (PostgreSQL / psql-compatible snippets)

-- High-frequency lookup (simulate parameter variation)
-- In psql you can \set name 'Kim Nguyen' and re-run.
-- Or emulate multiple names via a VALUES list:

WITH names(name) AS (
  VALUES ('Kim Nguyen'), ('John Doe'), ('Jane Smith'), ('Maria Garcia'), ('David Lee')
)
SELECT t.name, tr.traveler_id
FROM names t
JOIN traveler tr ON tr.traveler_name = t.name;

-- Periodic aggregation (top destinations)
\i sql/02_top5_destinations.sql

-- Average cost (can be scheduled to run hourly/daily by your job scheduler)
\i sql/04_avg_total_trip_cost.sql