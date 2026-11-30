# Complete a circular route

Implement `startingStation`. Each station supplies some fuel and requires fuel to reach the next station, wrapping from the last station back to the first. Return the index of a station from which a vehicle starting with an empty tank can complete one full clockwise loop. Return `-1` if no such station exists.

- `fuel[i]` is the fuel collected at station `i`.
- `cost[i]` is the fuel required to travel from station `i` to station `(i + 1) % fuel.length`.
- The two arrays always have equal length. An empty route has no valid start.
- Do not mutate either input array.

```sh
npm test
```

## Examples

```ts
startingStation([1, 2, 3, 4, 5], [3, 4, 5, 1, 2]);
// 3

startingStation([2, 3, 4], [3, 4, 3]);
// -1

startingStation([5], [5]);
// 0
```
