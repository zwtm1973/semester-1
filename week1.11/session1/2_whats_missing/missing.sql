-- QUESTION 4 (MEDIUM)
SELECT name, COUNT(*) FROM restaurants r LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id GROUP BY name ORDER BY COUNT(*) DESC;
-- There are no restaurants with no orders placed with them.

-- QUESTION 7 (HARDER)
SELECT name, COUNT(*) as num_orders FROM drivers d LEFT JOIN orders o ON d.driver_id = o.driver_id WHERE o.status = 'delivered'
 GROUP BY o.driver_id ORDER BY COUNT(*) ASC;
 -- There are no drivers who haven't delivered any orders marked 'delivered', though Nadia Varga has done the least.