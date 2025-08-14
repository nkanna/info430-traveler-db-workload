-- Top 5 most visited destinations
SELECT tp.destination, COUNT(*) AS visit_count
FROM trip_plan tp
GROUP BY tp.destination
ORDER BY visit_count DESC
LIMIT 5;