SELECT
  o.order_id,
  c.full_name AS customer_name,
  o.status AS order_status,
  p.payment_status,
  s.shipment_status,
  o.order_total
FROM orders AS o
JOIN customers AS c
  ON c.customer_id = o.customer_id
JOIN payments AS p
  ON p.order_id = o.order_id
JOIN shipments AS s
  ON s.order_id = o.order_id
WHERE o.order_id = 1001
ORDER BY o.order_id;
