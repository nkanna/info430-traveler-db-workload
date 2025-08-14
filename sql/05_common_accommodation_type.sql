-- Most common accommodation type
SELECT a.accommodation_type, COUNT(*) AS count
FROM trip_plan tp
JOIN accommodation a ON tp.accommodation_id = a.accommodation_id
GROUP BY a.accommodation_type
ORDER BY count DESC
LIMIT 1;