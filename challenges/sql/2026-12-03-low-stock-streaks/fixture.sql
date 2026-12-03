CREATE TABLE inventory_snapshots (
  product_id INTEGER NOT NULL,
  snapshot_date TEXT NOT NULL,
  quantity INTEGER NOT NULL,
  reorder_level INTEGER NOT NULL,
  PRIMARY KEY (product_id, snapshot_date)
);

INSERT INTO inventory_snapshots (product_id, snapshot_date, quantity, reorder_level) VALUES
  (1, '2026-03-01', 4, 5),
  (1, '2026-03-02', 3, 5),
  (1, '2026-03-03', 1, 5),
  (1, '2026-03-04', 5, 5),
  (1, '2026-03-05', 2, 5),
  (1, '2026-03-06', 1, 5),
  (2, '2026-03-01', 1, 3),
  (2, '2026-03-02', 2, 3),
  (2, '2026-03-03', 0, 3),
  (2, '2026-03-05', 0, 3),
  (2, '2026-03-06', 0, 3),
  (2, '2026-03-07', 0, 3),
  (3, '2026-03-10', 7, 8),
  (3, '2026-03-11', 7, 8),
  (3, '2026-03-12', 7, 8),
  (3, '2026-03-13', 8, 8),
  (3, '2026-03-14', 6, 8),
  (3, '2026-03-15', 6, 8),
  (3, '2026-03-16', 6, 8),
  (4, '2026-03-20', 0, 1),
  (4, '2026-03-21', 0, 1);

.read challenges/sql/2026-12-03-low-stock-streaks/solution.sql

CREATE TEMP TABLE expected (
  product_id INTEGER,
  streak_start TEXT,
  streak_end TEXT,
  days_low INTEGER
);
INSERT INTO expected VALUES
  (1, '2026-03-01', '2026-03-03', 3),
  (2, '2026-03-01', '2026-03-03', 3),
  (2, '2026-03-05', '2026-03-07', 3),
  (3, '2026-03-10', '2026-03-12', 3),
  (3, '2026-03-14', '2026-03-16', 3);

SELECT 'missing: ' || product_id || '/' || streak_start || '/' || streak_end || '/' || days_low
FROM (
  SELECT product_id, streak_start, streak_end, days_low FROM expected
  EXCEPT
  SELECT product_id, streak_start, streak_end, days_low FROM answer
)
UNION ALL
SELECT 'unexpected: ' || product_id || '/' || streak_start || '/' || streak_end || '/' || days_low
FROM (
  SELECT product_id, streak_start, streak_end, days_low FROM answer
  EXCEPT
  SELECT product_id, streak_start, streak_end, days_low FROM expected
);
