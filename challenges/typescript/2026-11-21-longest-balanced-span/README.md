# Longest balanced span

Implement `longestBalancedSpan`. Given an array containing only `0` and `1`, return the longest contiguous span containing the same number of zeroes and ones.

- Return an object with inclusive `start` and `end` indices, plus the matching `values`.
- When several spans have the same maximum length, return the one with the earliest `start` index.
- Return `null` if no non-empty balanced span exists.
- Do not mutate the input array.

```sh
npm test
```

## Examples

```ts
longestBalancedSpan([0, 1, 0, 0, 1, 1]);
// { start: 0, end: 5, values: [0, 1, 0, 0, 1, 1] }

longestBalancedSpan([1, 1, 0, 1]);
// { start: 1, end: 2, values: [1, 0] }

longestBalancedSpan([0, 0, 0]);
// null
```

The span must be contiguous; matching zeroes and ones drawn from separate regions do not count.
