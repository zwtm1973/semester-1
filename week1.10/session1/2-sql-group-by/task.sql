SELECT cuisine, count(restaurant_id) as NumRestaurants FROM restaurants GROUP BY cuisine;
-- Most cuisines have 2 restaurants, some have 4.

SELECT count(*), restaurant_id FROM menu_items GROUP BY restaurant_id;
-- most restaurants have about 10 items.

SELECT restaurant_id, round(AVG(price),2) AS AveragePrice FROM menu_items GROUP BY restaurant_id;
-- The most expensive restaurant overall is id 12.

SELECT count(*) AS NumItems, restaurant_id FROM menu_items GROUP BY restaurant_id ORDER BY NumItems DESC LIMIT 1;
-- The restaurant with the most is id 30, though it is a split tie.

SELECT status, count(order_id) AS NumOrders FROM orders GROUP BY status;
-- Question 5

SELECT driver_id, count(*) as NumOrders FROM orders GROUP BY driver_id;
-- The null column is all the orders that were performed by unregistered drivers.

SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id;
-- The difference between the two is that count(*) counts even null driver ids, while count(driver_id) does not count null driver ids.

SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine;
-- The name column only shows one of the multiple restaurant names who have their respective cuisine. Instead, a tuple could be used to display multiple names.

