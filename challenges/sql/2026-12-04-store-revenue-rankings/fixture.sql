CREATE TABLE sales (
  sale_id INTEGER PRIMARY KEY,
  store_id INTEGER NOT NULL,
  sold_at TEXT NOT NULL,
  amount INTEGER NOT NULL
);

INSERT INTO sales (sale_id, store_id, sold_at, amount) VALUES
  (1, 1, '2026-04-01', 70),
  (2, 1, '2026-04-20', 30),
  (3, 2, '2026-04-05', 100),
  (4, 3, '2026-04-07', 60),
  (5, 3, '2026-04-21', 40),
  (6, 1, '2026-05-02', 20),
  (7, 2, '2026-05-04', 120),
  (8, 2, '2026-05-16', 30),
  (9, 3, '2026-05-11', 150),
  (10, 4, '2026-05-23', 90),
  (11, 4, '2026-06-01', 200),
  (12, 5, '2026-06-15', 200),
  (13, 6, '2026-06-30', 50);

.read challenges/sql/2026-12-04-store-revenue-rankings/solution.sql

CREATE TEMP TABLE expected (
  sale_month TEXT,
  store_id INTEGER,
  monthly_revenue INTEGER,
  revenue_rank INTEGER
);
INSERT INTO expected VALUES
  ('2026-04', 1, 100, 1),
  ('2026-04', 2, 100, 1),
  ('2026-04', 3, 100, 1),
  ('2026-05', 2, 150, 1),
  ('2026-05', 3, 150, 1),
  ('2026-05', 4, 90, 3),
  ('2026-05', 1, 20, 4),
  ('2026-06', 4, 200, 1),
  ('2026-06', 5, 200, 1),
  ('2026-06', 6, 50, 3);

SELECT 'missing: ' || sale_month || '/' || store_id || '/' || monthly_revenue || '/' || revenue_rank
FROM (
  SELECT sale_month, store_id, monthly_revenue, revenue_rank FROM expected
  EXCEPT
  SELECT sale_month, store_id, monthly_revenue, revenue_rank FROM answer
)
UNION ALL
SELECT 'unexpected: ' || sale_month || '/' || store_id || '/' || monthly_revenue || '/' || revenue_rank
FROM (
  SELECT sale_month, store_id, monthly_revenue, revenue_rank FROM answer
  EXCEPT
  SELECT sale_month, store_id, monthly_revenue, revenue_rank FROM expected
);
