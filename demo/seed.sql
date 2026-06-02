-- Datos pequenos y legibles para la Clase 01.

BEGIN;

TRUNCATE TABLE
  shipments,
  payments,
  order_items,
  orders,
  products,
  customers
RESTART IDENTITY CASCADE;

INSERT INTO customers (customer_id, full_name, email, segment, created_at) VALUES
  (1, 'Ana Martinez', 'ana@example.com', 'enterprise', '2025-01-10'),
  (2, 'Bruno Garcia', 'bruno@example.com', 'smb', '2025-02-14'),
  (3, 'Carla Lopez', 'carla@example.com', 'consumer', '2025-03-03'),
  (4, 'Diego Perez', 'diego@example.com', 'enterprise', '2025-03-22'),
  (5, 'Elena Ruiz', 'elena@example.com', 'smb', '2025-04-02'),
  (6, 'Fabio Torres', 'fabio@example.com', 'consumer', '2025-04-20');

INSERT INTO products (product_id, product_name, category, base_price, active) VALUES
  (1, 'Laptop Support', 'services', 1200.00, TRUE),
  (2, 'Cloud Backup', 'services', 300.00, TRUE),
  (3, 'Analytics Dashboard', 'software', 450.00, TRUE),
  (4, 'USB Hub', 'accessories', 25.00, TRUE),
  (5, 'Mechanical Keyboard', 'accessories', 85.00, TRUE),
  (6, 'Office Chair', 'furniture', 220.00, TRUE),
  (7, 'Monitor 27', 'hardware', 260.00, TRUE),
  (8, 'Docking Station', 'hardware', 140.00, FALSE);

INSERT INTO orders (order_id, customer_id, order_date, status, order_total) VALUES
  (1001, 1, '2026-05-02', 'pending', 1500.00),
  (1002, 2, '2026-05-03', 'completed', 500.00),
  (1003, 3, '2026-05-04', 'shipped', 480.00),
  (1004, 4, '2026-05-05', 'paid', 195.00),
  (1005, 5, '2026-05-06', 'cancelled', 325.00),
  (1006, 6, '2026-05-07', 'paid', 345.00),
  (1007, 1, '2026-05-08', 'completed', 1200.00),
  (1008, 2, '2026-05-09', 'shipped', 775.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, line_total) VALUES
  (1, 1001, 1, 1, 1200.00, 1200.00),
  (2, 1001, 2, 1, 300.00, 300.00),
  (3, 1002, 3, 1, 450.00, 450.00),
  (4, 1002, 4, 2, 25.00, 50.00),
  (5, 1003, 6, 1, 220.00, 220.00),
  (6, 1003, 7, 1, 260.00, 260.00),
  (7, 1004, 5, 2, 85.00, 170.00),
  (8, 1004, 4, 1, 25.00, 25.00),
  (9, 1005, 2, 1, 300.00, 300.00),
  (10, 1005, 4, 1, 25.00, 25.00),
  (11, 1006, 7, 1, 260.00, 260.00),
  (12, 1006, 5, 1, 85.00, 85.00),
  (13, 1007, 1, 1, 1200.00, 1200.00),
  (14, 1008, 2, 1, 300.00, 300.00),
  (15, 1008, 4, 1, 25.00, 25.00),
  (16, 1008, 3, 1, 450.00, 450.00);

INSERT INTO payments (payment_id, order_id, payment_date, payment_status, payment_method, amount) VALUES
  (1, 1001, '2026-05-02', 'pending', 'card', 1500.00),
  (2, 1002, '2026-05-03', 'confirmed', 'card', 500.00),
  (3, 1003, '2026-05-04', 'confirmed', 'transfer', 480.00),
  (4, 1004, '2026-05-05', 'confirmed', 'card', 195.00),
  (5, 1005, '2026-05-06', 'failed', 'card', 325.00),
  (6, 1006, '2026-05-07', 'confirmed', 'card', 345.00),
  (7, 1007, '2026-05-08', 'confirmed', 'transfer', 1200.00),
  (8, 1008, '2026-05-09', 'confirmed', 'card', 775.00);

INSERT INTO shipments (shipment_id, order_id, shipment_date, shipment_status, carrier, delivery_days) VALUES
  (1, 1001, '2026-05-02', 'pending', 'pending', NULL),
  (2, 1002, '2026-05-05', 'delivered', 'DHL', 2),
  (3, 1003, '2026-05-06', 'in_transit', 'Estafeta', 3),
  (4, 1004, '2026-05-05', 'packed', 'DHL', 1),
  (5, 1005, '2026-05-06', 'pending', 'pending', NULL),
  (6, 1006, '2026-05-08', 'packed', 'FedEx', 1),
  (7, 1007, '2026-05-10', 'delivered', 'Estafeta', 2),
  (8, 1008, '2026-05-12', 'in_transit', 'DHL', 3);

COMMIT;

