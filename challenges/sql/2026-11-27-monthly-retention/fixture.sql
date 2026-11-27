CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  ordered_at TEXT NOT NULL
);

INSERT INTO orders VALUES
  (1, 1, '2026-01-05'),
  (2, 1, '2026-01-20'),
  (3, 2, '2026-01-11'),
  (4, 2, '2026-02-02'),
  (5, 3, '2026-02-14'),
  (6, 3, '2026-03-01'),
  (7, 4, '2026-03-10'),
  (8, 1, '2026-03-21'),
  (9, 4, '2026-04-04'),
  (10, 5, '2026-04-19');

.read challenges/sql/2026-11-27-monthly-retention/solution.sql

CREATE TEMP TABLE expected (
  month_start TEXT,
  active_customers INTEGER,
  retained_customers INTEGER,
  retention_rate REAL
);
INSERT INTO expected VALUES
  ('2026-01-01', 2, 0, 0.0),
  ('2026-02-01', 2, 1, 0.5),
  ('2026-03-01', 3, 1, 0.33),
  ('2026-04-01', 2, 1, 0.5);

SELECT 'missing: ' || month_start || '/' || active_customers || '/' || retained_customers || '/' || retention_rate
FROM (
  SELECT month_start, active_customers, retained_customers, retention_rate FROM expected
  EXCEPT
  SELECT month_start, active_customers, retained_customers, retention_rate FROM answer
)
UNION ALL
SELECT 'unexpected: ' || month_start || '/' || active_customers || '/' || retained_customers || '/' || retention_rate
FROM (
  SELECT month_start, active_customers, retained_customers, retention_rate FROM answer
  EXCEPT
  SELECT month_start, active_customers, retained_customers, retention_rate FROM expected
);
