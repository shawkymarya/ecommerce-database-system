-- Get all orders with customer names
SELECT o.id, c.name, o.total_amount, o.status
FROM `ORDER` o
JOIN CUSTOMER c ON
o.customer_id = c.id;

-- Get order details with products
SELECT o.id AS order_id, p.name, oi.quantity, oi.subtotal
FROM ORDER_ITEM oi
JOIN PRODUCT p ON oi.product_id = p.id
JOIN `ORDER` o ON oi.order_id = o.id;

-- Total sales per store
SELECT s.name, SUM(oi.subtotal) AS total_sales
FROM STORE s
JOIN PRODUCT p ON s.id = p.store_id
JOIN ORDER_ITEM oi ON p.id = oi.product_id
GROUP BY s.name;

-- Get shipment status of orders
SELECT o.id, sh.shipment_status
FROM `ORDER` o
JOIN SHIPMENT sh ON o.id = sh.order_id;

-- Get payment details
SELECT o.id, p.amount, p.payment_method
FROM `ORDER` o
JOIN PAYMENT p ON o.id = p.order_id;