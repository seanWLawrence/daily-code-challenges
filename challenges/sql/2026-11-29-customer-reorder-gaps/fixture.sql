CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  order_on TEXT NOT NULL,
  total_cents INTEGER NOT NULL,
  UNIQUE (customer_id, order_on)
);

INSERT INTO orders VALUES
  (101, 1, '2026-01-03', 2500),
  (102, 1, '2026-01-08', 1800),
  (103, 1, '2026-01-09', 4200),
  (104, 2, '2026-01-01', 900),
  (105, 2, '2026-02-01', 1200),
  (106, 3, '2026-01-15', 3100),
  (107, 4, '2025-12-31', 750),
  (108, 4, '2026-01-02', 1500);

.read challenges/sql/2026-11-29-customer-reorder-gaps/solution.sql

CREATE TEMP TABLE expected (
  customer_id INTEGER,
  previous_order_on TEXT,
  order_on TEXT,
  days_since_previous_order INTEGER
);
INSERT INTO expected VALUES
  (1, '2026-01-03', '2026-01-08', 5),
  (1, '2026-01-08', '2026-01-09', 1),
  (2, '2026-01-01', '2026-02-01', 31),
  (4, '2025-12-31', '2026-01-02', 2);

SELECT 'missing: ' || customer_id || '/' || previous_order_on || '/' || order_on || '/' || days_since_previous_order
FROM (
  SELECT customer_id, previous_order_on, order_on, days_since_previous_order FROM expected
  EXCEPT
  SELECT customer_id, previous_order_on, order_on, days_since_previous_order FROM answer
)
UNION ALL
SELECT 'unexpected: ' || customer_id || '/' || previous_order_on || '/' || order_on || '/' || days_since_previous_order
FROM (
  SELECT customer_id, previous_order_on, order_on, days_since_previous_order FROM answer
  EXCEPT
  SELECT customer_id, previous_order_on, order_on, days_since_previous_order FROM expected
);
