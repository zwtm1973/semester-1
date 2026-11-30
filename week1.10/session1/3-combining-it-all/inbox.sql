-- Harder

-- Q8:
SELECT cuisine, name, count(*) AS NumRestaurants FROM restaurants GROUP BY cuisine HAVING count(*) > 3;
-- There are only 2 cuisines with over 3 restaurants, and they are Indian and Italian, as you can see.

