# Car-pooling capacity

Implement `canCarPool`. Each trip is a tuple `[passengers, pickup, dropoff]`: the passengers board at `pickup` and leave at `dropoff`. Return whether a single vehicle with the given `capacity` can complete every trip.

- Locations are non-negative integers.
- A trip has `pickup < dropoff` and a positive passenger count.
- At the same location, dropoffs happen before pickups. For example, `[2, 1, 5]` and `[3, 5, 7]` require capacity `3`, not `5`.
- Do not mutate `trips`.

```sh
npm test
```

## Examples

```ts
canCarPool([[2, 1, 5], [3, 3, 7]], 4);
// false: five passengers ride from location 3 to 5

canCarPool([[2, 1, 5], [3, 5, 7]], 3);
// true: two passengers leave before three board at location 5

canCarPool([], 1);
// true
```
