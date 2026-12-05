# First multi-category order

The `orders` table records customer orders, and `order_items` records the category of every item in an order. Write a query that returns each customer's first order containing items from at least two distinct categories.

Return these columns:

- `customer_id`
- `order_id`
- `ordered_at`
- `category_count` — the number of distinct categories in that order

Each customer should appear at most once. If qualifying orders have the same `ordered_at`, choose the lower `order_id`. Sort results by `customer_id`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

If customer 8's order 101 contains `books` and `games`, while their earlier order 100 contains only `books`, their row is:

| customer_id | order_id | ordered_at | category_count |
| ---: | ---: | --- | ---: |
| 8 | 101 | 2026-12-05 10:30 | 2 |
