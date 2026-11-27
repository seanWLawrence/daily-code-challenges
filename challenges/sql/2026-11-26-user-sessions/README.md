# User sessions

Write a query that groups each user's activity events into sessions. A new session begins when an event occurs more than 30 minutes after that user's previous event.

Return:

- `user_id`
- `session_number` (starting at 1 separately for each user)
- `session_started_at`
- `session_ended_at`
- `event_count`

For events with the same timestamp, use `event_id` to determine their order. Sort final results by `user_id`, then `session_number`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

Given events for user 7 at `09:00`, `09:25`, and `10:00`, the first two belong to session 1 and the last belongs to session 2: its gap from `09:25` is 35 minutes.

| user_id | session_number | session_started_at | session_ended_at | event_count |
| --- | --- | --- | --- | --- |
| 7 | 1 | 2026-01-01 09:00 | 2026-01-01 09:25 | 2 |
| 7 | 2 | 2026-01-01 10:00 | 2026-01-01 10:00 | 1 |

Exactly 30 minutes remains in the current session; only a gap greater than 30 minutes starts a new one.
