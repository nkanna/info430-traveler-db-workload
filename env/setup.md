# Local setup (PostgreSQL)

1) Install PostgreSQL (v14+ recommended).
2) Create a database (e.g., `createdb traveler_db`).
3) (Optional) Create schema and seed data if available.
4) Run queries via psql:
   psql -d traveler_db -f sql/01_top_spend_single_trip.sql
   psql -d traveler_db -f sql/02_top5_destinations.sql

   # Parameterized example:
   # In psql:
   \set name 'Kim Nguyen'
   \i sql/03_lookup_traveler_id.sql