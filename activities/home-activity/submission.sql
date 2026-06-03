SELECT
  c.segment AS customer_segment,
  COUNT(DISTINCT o.order_id) AS confirmed_orders,
  SUM(p.amount) AS confirmed_revenue
FROM customers AS c
JOIN orders AS o
  ON o.customer_id = c.customer_id
JOIN payments AS p
  ON p.order_id = o.order_id
WHERE p.payment_status = 'confirmed'
GROUP BY c.segment
ORDER BY confirmed_revenue DESC, c.segment;
