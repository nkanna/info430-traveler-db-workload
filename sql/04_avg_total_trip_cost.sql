-- Average total cost (accommodation + transportation)
SELECT ROUND(AVG(a.accommodation_cost + trans.transportation_cost), 2) AS average_total_cost
FROM trip_plan tp
JOIN accommodation a ON tp.accommodation_id = a.accommodation_id
JOIN transportation trans ON tp.transportation_id = trans.transportation_id;