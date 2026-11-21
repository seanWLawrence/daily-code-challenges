CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  ordered_at TEXT NOT NULL,
  total_cents INTEGER NOT NULL
);

INSERT INTO orders VALUES
  (1, 1, '2026-01-05 09:00', 6000),
  (2, 1, '2026-01-20 14:00', 4000),
  (3, 1, '2026-02-10 10:00', 12000),
  (4, 1, '2026-03-15 12:00', 15000),
  (5, 1, '2026-04-01 09:00', 14000),
  (6, 2, '2026-01-10 09:00', 9000),
  (7, 2, '2026-02-10 09:00', 10000),
  (8, 2, '2026-04-10 09:00', 15000),
  (9, 3, '2026-05-03 09:00', 5000),
  (10, 3, '2026-06-03 09:00', 7000),
  (11, 3, '2026-07-03 09:00', 9000),
  (12, 3, '2026-08-03 09:00', 11000),
  (13, 4, '2025-12-15 09:00', 8000),
  (14, 4, '2026-01-15 09:00', 9000),
  (15, 4, '2026-02-15 09:00', 10000),
  (16, 5, '2026-02-15 09:00', 10000),
  (17, 5, '2026-03-15 09:00', 10000),
  (18, 5, '2026-04-15 09:00', 12000);

.read challenges/sql/2026-11-21-increasing-monthly-revenue/solution.sql

CREATE TEMP TABLE expected (
  customer_id INTEGER,
  run_start TEXT,
  run_end TEXT,
  months_in_run INTEGER
);
INSERT INTO expected VALUES
  (1, '2026-01', '2026-03', 3),
  (3, '2026-05', '2026-08', 4),
  (4, '2025-12', '2026-02', 3);

SELECT 'missing: ' || customer_id || '/' || run_start || '/' || run_end || '/' || months_in_run
FROM (
  SELECT customer_id, run_start, run_end, months_in_run FROM expected
  EXCEPT
  SELECT customer_id, run_start, run_end, months_in_run FROM answer
)
UNION ALL
SELECT 'unexpected: ' || customer_id || '/' || run_start || '/' || run_end || '/' || months_in_run
FROM (
  SELECT customer_id, run_start, run_end, months_in_run FROM answer
  EXCEPT
  SELECT customer_id, run_start, run_end, months_in_run FROM expected
);
