-- Which traveler spent the most on a single trip?
SELECT t.traveler_name,
       (a.accommodation_cost + trans.transportation_cost) AS total_cost
FROM trip tr
JOIN traveler t      ON tr.traveler_id = t.traveler_id
JOIN trip_plan tp    ON tr.trip_id = tp.trip_id
JOIN accommodation a ON tp.accommodation_id = a.accommodation_id
JOIN transportation trans ON tp.transportation_id = trans.transportation_id
ORDER BY total_cost DESC
LIMIT 1;