CREATE TABLE employees (
  employee_id INTEGER PRIMARY KEY,
  manager_id INTEGER REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_id, manager_id) VALUES
  (1, NULL),
  (2, 1),
  (3, 1),
  (4, 2),
  (5, 2),
  (6, 4),
  (7, NULL),
  (8, 7),
  (9, 8);

.read challenges/sql/2026-12-01-reporting-distances/solution.sql

CREATE TEMP TABLE expected (
  manager_id INTEGER,
  report_id INTEGER,
  levels_below INTEGER
);
INSERT INTO expected VALUES
  (1, 2, 1),
  (1, 3, 1),
  (1, 4, 2),
  (1, 5, 2),
  (1, 6, 3),
  (2, 4, 1),
  (2, 5, 1),
  (2, 6, 2),
  (4, 6, 1),
  (7, 8, 1),
  (7, 9, 2),
  (8, 9, 1);

SELECT 'missing: ' || manager_id || '/' || report_id || '/' || levels_below
FROM (
  SELECT manager_id, report_id, levels_below FROM expected
  EXCEPT
  SELECT manager_id, report_id, levels_below FROM answer
)
UNION ALL
SELECT 'unexpected: ' || manager_id || '/' || report_id || '/' || levels_below
FROM (
  SELECT manager_id, report_id, levels_below FROM answer
  EXCEPT
  SELECT manager_id, report_id, levels_below FROM expected
);
