CREATE TABLE activity_events (
  event_id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL,
  occurred_at TEXT NOT NULL
);

INSERT INTO activity_events VALUES
  (1, 1, '2026-01-01 09:00'),
  (2, 1, '2026-01-01 09:30'),
  (3, 1, '2026-01-01 10:01'),
  (4, 1, '2026-01-01 10:10'),
  (5, 2, '2026-01-02 13:00'),
  (6, 2, '2026-01-02 13:00'),
  (7, 2, '2026-01-02 13:31'),
  (8, 3, '2026-01-03 08:00');

.read challenges/sql/2026-11-26-user-sessions/solution.sql

CREATE TEMP TABLE expected (
  user_id INTEGER,
  session_number INTEGER,
  session_started_at TEXT,
  session_ended_at TEXT,
  event_count INTEGER
);
INSERT INTO expected VALUES
  (1, 1, '2026-01-01 09:00', '2026-01-01 09:30', 2),
  (1, 2, '2026-01-01 10:01', '2026-01-01 10:10', 2),
  (2, 1, '2026-01-02 13:00', '2026-01-02 13:00', 2),
  (2, 2, '2026-01-02 13:31', '2026-01-02 13:31', 1),
  (3, 1, '2026-01-03 08:00', '2026-01-03 08:00', 1);

SELECT 'missing: ' || user_id || '/' || session_number || '/' || session_started_at || '/' || session_ended_at || '/' || event_count
FROM (
  SELECT user_id, session_number, session_started_at, session_ended_at, event_count FROM expected
  EXCEPT
  SELECT user_id, session_number, session_started_at, session_ended_at, event_count FROM answer
)
UNION ALL
SELECT 'unexpected: ' || user_id || '/' || session_number || '/' || session_started_at || '/' || session_ended_at || '/' || event_count
FROM (
  SELECT user_id, session_number, session_started_at, session_ended_at, event_count FROM answer
  EXCEPT
  SELECT user_id, session_number, session_started_at, session_ended_at, event_count FROM expected
);
