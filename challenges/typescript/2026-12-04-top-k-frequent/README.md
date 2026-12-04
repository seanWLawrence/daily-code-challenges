# Top K frequent elements

Implement `topKFrequent`. Given an array of integers and a positive integer `k`, return the `k` distinct values that occur most often.

- Return values in descending order of frequency.
- If two values have the same frequency, put the smaller value first.
- `k` will be at least `1` and no greater than the number of distinct values.
- Do not mutate the input array.
- Aim for `O(n log k)` time or better, where `n` is the length of `values`.

```sh
npm test
```

## Examples

```ts
topKFrequent([1, 1, 1, 2, 2, 3], 2);
// [1, 2]

topKFrequent([4, 4, 2, 2, 1, 1], 3);
// [1, 2, 4]

topKFrequent([-1, -1, 0, 0, 0, 2], 2);
// [0, -1]
```
