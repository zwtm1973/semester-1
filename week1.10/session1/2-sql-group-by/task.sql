SELECT cuisine, count(restaurant_id) as NumRestaurants FROM restaurants GROUP BY cuisine;
-- Most cuisines have 2 restaurants, some have 4.

SELECT count(*), restaurant_id FROM menu_items GROUP BY restaurant_id;
-- most restaurants have about 10 items.