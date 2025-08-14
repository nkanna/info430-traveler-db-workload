-- Lookup a traveler id by name (parameterized)
-- Usage inside psql:
-- \set name 'Kim Nguyen'
-- \i sql/03_lookup_traveler_id.sql
SELECT traveler_id
FROM traveler
WHERE traveler_name = :name;