-- +goose Up
-- +goose StatementBegin

-- Insert dummy products
INSERT INTO products (name, price_in_centers, quantity)
VALUES
  ('Mechanical Keyboard', 8999, 120),
  ('Gaming Mouse', 4999, 200),
  ('USB-C Cable', 799, 500),
  ('Noise Cancelling Headphones', 15999, 75),
  ('4K Monitor', 29999, 40),
  ('Laptop Stand', 1999, 150),
  ('External SSD 1TB', 10999, 60),
  ('Webcam HD', 3499, 90),
  ('Desk Lamp', 1299, 180),
  ('Portable Speaker', 2599, 140);

-- Insert dummy orders (customers 1–4)
INSERT INTO orders (customer_id)
VALUES (1), (2), (3), (4);

-- Insert dummy order items
-- Order 1
INSERT INTO order_items (order_id, product_id, quantity, price_cents)
VALUES
  (1, 1, 1, 8999),
  (1, 3, 2, 799),
  (1, 6, 1, 1999);

-- Order 2
INSERT INTO order_items (order_id, product_id, quantity, price_cents)
VALUES
  (2, 4, 1, 15999),
  (2, 2, 1, 4999);

-- Order 3
INSERT INTO order_items (order_id, product_id, quantity, price_cents)
VALUES
  (3, 5, 1, 29999);

-- Order 4
INSERT INTO order_items (order_id, product_id, quantity, price_cents)
VALUES
  (4, 8, 1, 3499),
  (4, 9, 2, 1299);

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

-- Delete all dummy data
TRUNCATE order_items RESTART IDENTITY CASCADE;
TRUNCATE orders RESTART IDENTITY CASCADE;
TRUNCATE products RESTART IDENTITY CASCADE;

-- +goose StatementEnd
