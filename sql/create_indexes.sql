-- Indexes implemented for workload performance

-- Supports high-frequency name lookups (Query 3)
CREATE INDEX IF NOT EXISTS idx_traveler_name ON traveler(traveler_name);

-- Supports joins used by Queries 1, 4, and 5
CREATE INDEX IF NOT EXISTS idx_accommodation_id ON accommodation(accommodation_id);
