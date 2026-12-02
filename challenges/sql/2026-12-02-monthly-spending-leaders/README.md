# Monthly spending leaders

The `orders` table records completed orders. Write a query that returns every customer tied for the highest total spending in each calendar month.

Return these columns:

- `order_month` — the calendar month in `YYYY-MM` form
- `customer_id`
- `total_spend_cents` — the customer's total for that month

Include ties. Do not return customers who placed no orders. Sort by `order_month`, then `customer_id`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If customer 4 spends 1,200 cents and customer 9 spends 1,200 cents in March, both are returned for March:

| order_month | customer_id | total_spend_cents |
| --- | --- | --- |
| 2026-03 | 4 | 1200 |
| 2026-03 | 9 | 1200 |
