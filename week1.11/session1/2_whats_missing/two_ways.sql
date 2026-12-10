-- QUESTION 4 (MEDIUM)
SELECT restaurant_id, COUNT(*) FROM orders GROUP BY restaurant_id ORDER BY COUNT(*) DESC;
-- Same as other way, but simpler and restaurants are labelled by id

-- QUESTION 7 (HARDER)
SELECT driver_id, COUNT(*) FROM orders WHERE status = 'delivered' GROUP BY driver_id ORDER BY COUNT(*) ASC;
-- a more compact version of the same query.