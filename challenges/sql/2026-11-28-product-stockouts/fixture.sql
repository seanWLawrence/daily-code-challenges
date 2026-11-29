CREATE TABLE inventory_snapshots (
  product_id INTEGER NOT NULL,
  snapshot_on TEXT NOT NULL,
  quantity INTEGER NOT NULL,
  PRIMARY KEY (product_id, snapshot_on)
);

INSERT INTO inventory_snapshots VALUES
  (10, '2026-01-01', 4),
  (10, '2026-01-02', 0),
  (10, '2026-01-03', 0),
  (10, '2026-01-04', 7),
  (10, '2026-01-05', 0),
  (10, '2026-01-07', 0),
  (10, '2026-01-08', 0),
  (20, '2026-01-01', 0),
  (20, '2026-01-02', 2),
  (20, '2026-01-03', 0),
  (20, '2026-01-04', 0),
  (30, '2026-01-02', 5);

.read challenges/sql/2026-11-28-product-stockouts/solution.sql

CREATE TEMP TABLE expected (
  product_id INTEGER,
  stockout_started_on TEXT,
  stockout_ended_on TEXT,
  days_out_of_stock INTEGER
);
INSERT INTO expected VALUES
  (10, '2026-01-02', '2026-01-03', 2),
  (10, '2026-01-05', '2026-01-05', 1),
  (10, '2026-01-07', '2026-01-08', 2),
  (20, '2026-01-01', '2026-01-01', 1),
  (20, '2026-01-03', '2026-01-04', 2);

SELECT 'missing: ' || product_id || '/' || stockout_started_on || '/' || stockout_ended_on || '/' || days_out_of_stock
FROM (
  SELECT product_id, stockout_started_on, stockout_ended_on, days_out_of_stock FROM expected
  EXCEPT
  SELECT product_id, stockout_started_on, stockout_ended_on, days_out_of_stock FROM answer
)
UNION ALL
SELECT 'unexpected: ' || product_id || '/' || stockout_started_on || '/' || stockout_ended_on || '/' || days_out_of_stock
FROM (
  SELECT product_id, stockout_started_on, stockout_ended_on, days_out_of_stock FROM answer
  EXCEPT
  SELECT product_id, stockout_started_on, stockout_ended_on, days_out_of_stock FROM expected
);
