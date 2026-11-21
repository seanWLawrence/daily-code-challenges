# Increasing monthly revenue

Write a query that finds each customer's longest run of consecutive calendar months in which their monthly order total strictly increases. Return:

- `customer_id`
- `run_start`
- `run_end`
- `months_in_run`

Rules:

- Sum all orders for a customer within a month before comparing that month to the next one.
- A run must cover adjacent calendar months. A missing month breaks a run.
- A run includes every month in it, including its first (lowest) monthly total.
- Return only runs of at least three months.
- If a customer has multiple equally long qualifying runs, return the one with the earliest `run_start`.
- Sort by `customer_id`.

Create a temporary view named `answer`.

```sh
npm test
```

## Example

If a customer's monthly totals are `$100` in January, `$140` in February, and `$180` in March, the result is:

| customer_id | run_start | run_end | months_in_run |
| --- | --- | --- | --- |
| 7 | 2026-01 | 2026-03 | 3 |

April would break that run if its total were `$180` or less. Skipping February would also break the run even if March were higher than January.
