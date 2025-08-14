# Schema Notes (conceptual)

Tables (simplified):
- traveler(traveler_id PK, traveler_name, ...)
- trip(trip_id PK, traveler_id FK, ...)
- trip_plan(trip_id FK, accommodation_id FK, transportation_id FK, destination, ...)
- accommodation(accommodation_id PK, accommodation_type, accommodation_cost, ...)
- transportation(transportation_id PK, transportation_cost, ...)

Relationships:
- A traveler has many trips (`traveler` 1..* `trip`)
- A trip has one trip_plan (`trip` 1..1 `trip_plan`)
- A trip_plan references `accommodation` and `transportation` rows