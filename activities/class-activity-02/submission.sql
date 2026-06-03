SELECT
  pr.category AS category,
  COUNT(DISTINCT o.order_id) AS orders_count,
  SUM(oi.line_total) AS gross_revenue
FROM orders AS o
JOIN order_items AS oi
  ON oi.order_id = o.order_id
JOIN products AS pr
  ON pr.product_id = oi.product_id
WHERE o.status <> 'cancelled'
GROUP BY pr.category
ORDER BY gross_revenue DESC, pr.category;
