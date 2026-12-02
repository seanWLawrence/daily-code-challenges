CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  ordered_at TEXT NOT NULL,
  total_cents INTEGER NOT NULL
);

INSERT INTO orders (order_id, customer_id, ordered_at, total_cents) VALUES
  (1, 1, '2026-01-03 09:00:00', 500),
  (2, 1, '2026-01-24 14:00:00', 200),
  (3, 2, '2026-01-11 10:30:00', 700),
  (4, 3, '2026-01-18 16:00:00', 650),
  (5, 1, '2026-02-02 12:00:00', 300),
  (6, 2, '2026-02-07 08:00:00', 200),
  (7, 2, '2026-02-20 18:00:00', 400),
  (8, 3, '2026-02-09 11:00:00', 600),
  (9, 4, '2026-03-01 09:15:00', 1200),
  (10, 5, '2026-03-17 15:45:00', 1200),
  (11, 5, '2026-03-22 10:00:00', -50),
  (12, 6, '2026-03-28 13:00:00', 1150);

.read challenges/sql/2026-12-02-monthly-spending-leaders/solution.sql

CREATE TEMP TABLE expected (
  order_month TEXT,
  customer_id INTEGER,
  total_spend_cents INTEGER
);
INSERT INTO expected VALUES
  ('2026-01', 1, 700),
  ('2026-01', 2, 700),
  ('2026-02', 2, 600),
  ('2026-02', 3, 600),
  ('2026-03', 4, 1200);

SELECT 'missing: ' || order_month || '/' || customer_id || '/' || total_spend_cents
FROM (
  SELECT order_month, customer_id, total_spend_cents FROM expected
  EXCEPT
  SELECT order_month, customer_id, total_spend_cents FROM answer
)
UNION ALL
SELECT 'unexpected: ' || order_month || '/' || customer_id || '/' || total_spend_cents
FROM (
  SELECT order_month, customer_id, total_spend_cents FROM answer
  EXCEPT
  SELECT order_month, customer_id, total_spend_cents FROM expected
);
