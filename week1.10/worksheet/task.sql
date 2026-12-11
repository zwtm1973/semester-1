-- W1
SELECT m.membership, COUNT(trip_id) as trips_taken, ROUND(SUM(t.cost), 2) as total_cost
FROM members m LEFT JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership ORDER BY trips_taken DESC;
-- W2
SELECT m.first_name, m.last_name, COUNT(*) as num_trips
FROM members m LEFT JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id HAVING num_trips > 10
ORDER BY num_trips DESC, last_name ASC;
-- W3
SELECT t.trip_id, m.last_name, s.name as station_name, t.duration_mins
FROM trips t LEFT JOIN members m ON t.member_id = m.member_id
LEFT JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;
-- W4
SELECT s.name, COUNT(*) as num_trips
FROM stations s LEFT JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name HAVING num_trips > 5
ORDER BY num_trips DESC, s.name ASC;
-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) as total_spent
FROM trips t LEFT JOIN members m ON t.member_id = m.member_id
LEFT JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.last_name HAVING total_spent > 50.00
ORDER BY total_spent DESC;