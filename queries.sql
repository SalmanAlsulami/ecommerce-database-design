USE ecommerce_portfolio;

-- 1) Outstanding balance per order.
-- Items and payments are aggregated separately before joining;
-- joining them directly would double the total of split-payment orders (1008).
SELECT o.order_id,
       o.status,
       i.order_total,
       COALESCE(p.paid, 0) AS paid,
       i.order_total - COALESCE(p.paid, 0) AS balance_due
FROM orders o
JOIN (SELECT order_id, SUM(quantity * unit_price) AS order_total
      FROM order_items
      GROUP BY order_id) i ON i.order_id = o.order_id
LEFT JOIN (SELECT order_id, SUM(amount) AS paid
           FROM payments
           GROUP BY order_id) p ON p.order_id = o.order_id
WHERE o.status <> 'cancelled'
  AND i.order_total > COALESCE(p.paid, 0)
ORDER BY o.order_id;

-- 2) Customers who have never placed an order.
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- 3) Items sold at a price different from the current price.
SELECT oi.order_id, p.product_name, p.sku,
       oi.unit_price AS sold_price,
       p.unit_price  AS current_price
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
WHERE oi.unit_price <> p.unit_price
ORDER BY oi.order_id, p.product_id;

-- 4) Sales by region, excluding cancelled orders.
SELECT ci.region,
       COUNT(DISTINCT o.order_id) AS orders_count,
       SUM(oi.quantity * oi.unit_price) AS sales
FROM cities ci
JOIN customers c    ON c.city_id = ci.city_id
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'cancelled'
GROUP BY ci.region
ORDER BY sales DESC;
