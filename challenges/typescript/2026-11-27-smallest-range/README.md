# Smallest range covering every list

Implement `smallestRange`. Given an array of sorted integer arrays, return the inclusive range `[start, end]` with the smallest width that contains at least one number from every input array.

- Every inner array is non-empty and sorted in non-decreasing order.
- Negative numbers and duplicates are allowed.
- If several valid ranges have the same width, return the one with the smaller `start`.
- Do not mutate the input arrays.

```sh
npm test
```

## Examples

```ts
smallestRange([
  [4, 10, 15, 24, 26],
  [0, 9, 12, 20],
  [5, 18, 22, 30]
]);
// [20, 24]

smallestRange([[1, 5], [2, 6], [3, 7]]);
// [1, 3]
```

For a single input array, the answer is its smallest one-value range: `[array[0], array[0]]`.
