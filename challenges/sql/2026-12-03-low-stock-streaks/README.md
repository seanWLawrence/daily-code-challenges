# Low-stock streaks

The `inventory_snapshots` table records each product's quantity once per day. Write a query that returns every run of **at least three consecutive calendar days** on which a product was below its `reorder_level`.

Return these columns:

- `product_id`
- `streak_start` — first low-stock date in `YYYY-MM-DD` form
- `streak_end` — last low-stock date in `YYYY-MM-DD` form
- `days_low` — number of dates in the run

Only rows where `quantity < reorder_level` belong to a streak. A missing date breaks a streak, as does a date at or above the reorder level. Sort by `product_id`, then `streak_start`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If product 8 is low on March 3–5, has no snapshot on March 6, then is low on March 7–9, return two rows:

| product_id | streak_start | streak_end | days_low |
| --- | --- | --- | --- |
| 8 | 2026-03-03 | 2026-03-05 | 3 |
| 8 | 2026-03-07 | 2026-03-09 | 3 |
