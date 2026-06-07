EXPLAIN ANALYZE
SELECT
    co.order_id,
    c.first_name || ' ' || c.last_name as customer_name,
    s.store_name,
    i.item_name,
    oi.quantity,
    sh.shipping_cost
FROM customer_order co
         JOIN customer c ON co.customer_id = c.customer_id
         JOIN store s ON co.store_id = s.store_id
         JOIN shipping sh ON co.shipping_id = sh.shipping_id
         JOIN order_item oi ON co.order_id = oi.order_id
         JOIN item i ON oi.item_id = i.item_id
WHERE
    sh.shipping_cost > 50
        AND s.city = 'kazan'
   OR i.unit_price > 900;
-- https://explain.tensor.ru/archive/explain/5d47ce80d21d149e756a2ceae4569be9:0:2025-04-23
