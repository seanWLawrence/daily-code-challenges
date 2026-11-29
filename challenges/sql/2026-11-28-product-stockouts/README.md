# Product stockout periods

Write a query that finds every continuous period during which a product was out of stock. Each row in `inventory_snapshots` represents that product's end-of-day quantity.

Return:

- `product_id`
- `stockout_started_on`
- `stockout_ended_on`
- `days_out_of_stock`

An out-of-stock day has `quantity = 0`. Consecutive calendar days for the same product belong to the same period. A missing date breaks a period, even if the surrounding snapshots both have quantity `0`. Sort by `product_id`, then `stockout_started_on`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

For product 10, zero-quantity snapshots on January 3 and January 4 form one two-day period. A zero snapshot on January 6 begins a new period because January 5 is not out of stock.

| product_id | stockout_started_on | stockout_ended_on | days_out_of_stock |
| --- | --- | --- | --- |
| 10 | 2026-01-03 | 2026-01-04 | 2 |
| 10 | 2026-01-06 | 2026-01-06 | 1 |
