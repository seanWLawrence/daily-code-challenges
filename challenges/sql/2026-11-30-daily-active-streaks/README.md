# Daily active streaks

Write a query that finds every consecutive-day activity streak for each user. A user can have many events on a day, but a streak should count that date only once.

Return:

- `user_id`
- `streak_started_on`
- `streak_ended_on`
- `active_days`

Only return streaks lasting **at least two calendar days**. Sort by `user_id`, then `streak_started_on`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If user 7 is active on January 1, January 2, and January 4, the result contains one streak:

| user_id | streak_started_on | streak_ended_on | active_days |
| --- | --- | --- | --- |
| 7 | 2026-01-01 | 2026-01-02 | 2 |
