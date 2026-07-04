-- INNER JOIN — 2 tables
-- Show each order with customer city and state
SELECT o. order_id,
	o.customer_id,
	o.order_status,
	c.customer_city,
	c.customer_state
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LIMIT 10;

-- INNER JOIN — 2 tables
-- Show each order with price and freight value
SELECT o.order_id,
	o.order_status,
	oi.price,
	oi.freight_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id

-- INNER JOIN — 3 tables
-- Show each order with customer city and price paid
SELECT o.order_id,
	c.customer_city,
	oi.price
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id


-- INNER JOIN — 4 tables
-- Show each order with customer city, price, and seller city
SELECT o.order_id,
	c.customer_city,
	oi.price,
	s.seller_city
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN sellers s ON s.seller_id = oi.seller_id


-- INNER JOIN + GROUP BY
-- Which customer city placed the most orders? Top 5
SELECT c.customer_city,
	COUNT (o.order_id) AS total_order
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_city
ORDER BY total_order DESC
LIMIT 5;

-- LEFT JOIN
-- Show all customers including those who never ordered
SELECT c.customer_id,
	o.order_id
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id

-- LEFT JOIN + WHERE NULL
-- Find customers who have NEVER placed an order
SELECT c.customer_id,
	o.order_id
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL

-- SUBQUERY
-- Find all orders where price is higher than average price
SELECT order_id, price
FROM order_items
WHERE price > (
	SELECT AVG(price)
	FROM order_items
);