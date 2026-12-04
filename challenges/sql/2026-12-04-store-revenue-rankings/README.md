# Store revenue rankings

The `sales` table records individual sales. Write a query that returns each store's monthly revenue and its revenue rank within that month.

Return these columns:

- `sale_month` — in `YYYY-MM` form
- `store_id`
- `monthly_revenue` — the sum of `amount`
- `revenue_rank` — `1` for the greatest monthly revenue, with tied stores sharing a rank and the next rank skipped

Include only stores with at least one sale in the month. Sort by `sale_month`, then `revenue_rank`, then `store_id`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If, in May, store 2 and store 7 each earn 150 while store 4 earns 90, the result is:

| sale_month | store_id | monthly_revenue | revenue_rank |
| --- | --- | ---: | ---: |
| 2026-05 | 2 | 150 | 1 |
| 2026-05 | 7 | 150 | 1 |
| 2026-05 | 4 | 90 | 3 |
