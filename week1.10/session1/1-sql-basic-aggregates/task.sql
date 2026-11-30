SELECT max(restaurant_id) FROM restaurants;
-- There are 30 restaurants in leeds eats.

SELECT max(price), min(price) FROM menu_items;
-- The max is 15.95 and the min is 3.5.

SELECT round(AVG(rating),2) AS AverageRating FROM reviews;
-- The average rating is 3.81.

SELECT count(*) FROM menu_items WHERE is_vegetarian = true;
-- There are 144 vegetarian menu items.

SELECT round(sum(delivery_fee),2) FROM orders;
-- 3083.24 is the total sum or order costs.

SELECT count(*) FROM orders WHERE order_time LIKE '2026-11-%';
-- There were 125 orders in Nov 2026

SELECT COUNT(*), COUNT(phone) FROM customers;
-- The numbers are different as some customers choose to use their right to not have their phone number stored.