-- Harder

-- Q8:
SELECT cuisine, name, count(*) AS NumRestaurants FROM restaurants GROUP BY cuisine HAVING count(*) > 3;
-- There are only 2 cuisines with over 3 restaurants, and they are Indian and Italian, as you can see.

-- Q9:
SELECT restaurant_id, count(*) AS NumItems FROM menu_items GROUP BY restaurant_id ORDER BY count(*) ASC;
-- With this query we can see that each restaurant has at least one menu item, and the least is 8, shared by many entries.

-- Q10:
SELECT customer_id, referred_by, count(*) as NumReferredBy FROM customers GROUP BY customer_id HAVING count(*) > 1;
-- Returns nothing, so no one has been referred by multiple people.
SELECT referred_by as Customer, count(*) as Referrals FROM customers GROUP BY referred_by ORDER BY count(*) DESC;
-- This query shows that most customers don't refer (hence 'none'), but customers with id 6 and 67 both referred 2 people.