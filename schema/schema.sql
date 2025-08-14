-- Minimal schema to run example queries locally
CREATE TABLE IF NOT EXISTS traveler (
  traveler_id SERIAL PRIMARY KEY,
  traveler_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS accommodation (
  accommodation_id SERIAL PRIMARY KEY,
  accommodation_type TEXT,
  accommodation_cost NUMERIC
);

CREATE TABLE IF NOT EXISTS transportation (
  transportation_id SERIAL PRIMARY KEY,
  transportation_cost NUMERIC
);

CREATE TABLE IF NOT EXISTS trip (
  trip_id SERIAL PRIMARY KEY,
  traveler_id INT REFERENCES traveler(traveler_id)
);

CREATE TABLE IF NOT EXISTS trip_plan (
  trip_id INT REFERENCES trip(trip_id),
  accommodation_id INT REFERENCES accommodation(accommodation_id),
  transportation_id INT REFERENCES transportation(transportation_id),
  destination TEXT
);
