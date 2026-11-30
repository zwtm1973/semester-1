.headers on
.mode column


BEGIN;
    INSERT INTO orders 
        (order_id, customer_id, restaurant_id)
        values (5002, 1, 25);
    INSERT INTO order_items
        values (5002, 999, 1);
COMMIT;
-- This is completely allowed, but can cause some problems when checking the order item and seeing 999. This shouldn't be commited.