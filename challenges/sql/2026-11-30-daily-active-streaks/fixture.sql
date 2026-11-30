CREATE TABLE events (
  event_id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL,
  occurred_at TEXT NOT NULL
);

INSERT INTO events VALUES
  (1, 1, '2026-01-01 09:00:00'),
  (2, 1, '2026-01-01 16:30:00'),
  (3, 1, '2026-01-02 08:15:00'),
  (4, 1, '2026-01-04 12:00:00'),
  (5, 1, '2026-01-05 13:00:00'),
  (6, 1, '2026-01-06 14:00:00'),
  (7, 2, '2026-02-10 10:00:00'),
  (8, 2, '2026-02-12 10:00:00'),
  (9, 3, '2026-03-01 09:00:00'),
  (10, 3, '2026-03-02 09:00:00'),
  (11, 3, '2026-03-03 09:00:00'),
  (12, 3, '2026-03-05 09:00:00');

.read challenges/sql/2026-11-30-daily-active-streaks/solution.sql

CREATE TEMP TABLE expected (
  user_id INTEGER,
  streak_started_on TEXT,
  streak_ended_on TEXT,
  active_days INTEGER
);
INSERT INTO expected VALUES
  (1, '2026-01-01', '2026-01-02', 2),
  (1, '2026-01-04', '2026-01-06', 3),
  (3, '2026-03-01', '2026-03-03', 3);

SELECT 'missing: ' || user_id || '/' || streak_started_on || '/' || streak_ended_on || '/' || active_days
FROM (
  SELECT user_id, streak_started_on, streak_ended_on, active_days FROM expected
  EXCEPT
  SELECT user_id, streak_started_on, streak_ended_on, active_days FROM answer
)
UNION ALL
SELECT 'unexpected: ' || user_id || '/' || streak_started_on || '/' || streak_ended_on || '/' || active_days
FROM (
  SELECT user_id, streak_started_on, streak_ended_on, active_days FROM answer
  EXCEPT
  SELECT user_id, streak_started_on, streak_ended_on, active_days FROM expected
);
