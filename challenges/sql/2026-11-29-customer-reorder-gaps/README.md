# Customer reorder gaps

Write a query that finds each gap between consecutive orders for every customer. Each row in `orders` is one order, and no customer places more than one order on a calendar day.

Return:

- `customer_id`
- `previous_order_on`
- `order_on`
- `days_since_previous_order`

Only include an order when that customer has a prior order. `days_since_previous_order` is the calendar-day difference between the two dates. Sort by `customer_id`, then `order_on`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If customer 1 orders on January 3, January 8, and January 9, the result includes a five-day gap followed by a one-day gap:

| customer_id | previous_order_on | order_on | days_since_previous_order |
| --- | --- | --- | --- |
| 1 | 2026-01-03 | 2026-01-08 | 5 |
| 1 | 2026-01-08 | 2026-01-09 | 1 |
