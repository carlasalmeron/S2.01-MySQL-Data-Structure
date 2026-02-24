USE pizzeria;

SELECT SUM(po.quantity) AS drinks_sold
FROM product_order po
JOIN product p ON po.product_id = p.product_id
JOIN customer_order co ON po.customer_order_id = co.customer_order_id
JOIN customer c ON co.customer_id = c.customer_id
JOIN location l ON c.location_id = l.location_id
WHERE p.type_product = 'drink'
AND l.name = 'Madrid Centro';

SELECT COUNT(*) AS total_orders
FROM customer_order co
JOIN worker w ON co.delivery_id = w.worker_id
WHERE w.name = 'David';