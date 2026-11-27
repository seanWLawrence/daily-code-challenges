# Monthly customer retention

Write a query that calculates monthly customer retention. A customer is retained in a month when they placed at least one order in both that calendar month and the immediately preceding calendar month.

Return:

- `month_start` — the first day of the current month, as `YYYY-MM-DD`
- `active_customers` — distinct customers with an order in that month
- `retained_customers` — those active customers who were also active in the prior month
- `retention_rate` — `retained_customers / active_customers`, rounded to 2 decimal places

Return one row for every month that has at least one order, sorted by `month_start`. For the earliest active month, `retained_customers` is `0`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If January has customers 1 and 2, while February has customers 2 and 3, February has 2 active customers, 1 retained customer, and a retention rate of `0.50`.

Orders within a month count only once per customer. A customer active in January and March, but not February, is not retained in March.
