CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  ordered_at TEXT NOT NULL
);

CREATE TABLE order_items (
  item_id INTEGER PRIMARY KEY,
  order_id INTEGER NOT NULL,
  category TEXT NOT NULL
);

INSERT INTO orders (order_id, customer_id, ordered_at) VALUES
  (1, 10, '2026-11-01 09:00'),
  (2, 10, '2026-11-03 09:00'),
  (3, 10, '2026-11-04 09:00'),
  (4, 20, '2026-11-02 10:00'),
  (5, 20, '2026-11-02 10:00'),
  (6, 30, '2026-11-05 12:00'),
  (7, 40, '2026-11-06 13:00');

INSERT INTO order_items (item_id, order_id, category) VALUES
  (1, 1, 'books'),
  (2, 1, 'books'),
  (3, 2, 'books'),
  (4, 2, 'games'),
  (5, 3, 'music'),
  (6, 3, 'games'),
  (7, 3, 'books'),
  (8, 4, 'home'),
  (9, 4, 'kitchen'),
  (10, 5, 'garden'),
  (11, 5, 'tools'),
  (12, 6, 'books'),
  (13, 6, 'books'),
  (14, 7, 'outdoors'),
  (15, 7, 'fitness'),
  (16, 7, 'fitness');

.read challenges/sql/2026-12-05-first-multi-category-order/solution.sql

CREATE TEMP TABLE expected (
  customer_id INTEGER,
  order_id INTEGER,
  ordered_at TEXT,
  category_count INTEGER
);
INSERT INTO expected VALUES
  (10, 2, '2026-11-03 09:00', 2),
  (20, 4, '2026-11-02 10:00', 2),
  (40, 7, '2026-11-06 13:00', 2);

SELECT 'missing: ' || customer_id || '/' || order_id || '/' || ordered_at || '/' || category_count
FROM (
  SELECT customer_id, order_id, ordered_at, category_count FROM expected
  EXCEPT
  SELECT customer_id, order_id, ordered_at, category_count FROM answer
)
UNION ALL
SELECT 'unexpected: ' || customer_id || '/' || order_id || '/' || ordered_at || '/' || category_count
FROM (
  SELECT customer_id, order_id, ordered_at, category_count FROM answer
  EXCEPT
  SELECT customer_id, order_id, ordered_at, category_count FROM expected
);
