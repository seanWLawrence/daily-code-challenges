# Maximum non-adjacent sum

Implement `maxNonAdjacentSum`. Given an array of integers, return the largest sum you can make by selecting zero or more values such that no two selected values are adjacent in the original array.

- You may select no values, so the result is `0` when every value is negative.
- Return `0` for an empty array.
- Do not mutate the input array.
- The result fits within JavaScript's safe integer range.

```sh
npm test
```

## Examples

```ts
maxNonAdjacentSum([3, 2, 7, 10]);
// 13, by selecting 3 and 10

maxNonAdjacentSum([5, 1, 1, 5]);
// 10, by selecting both 5s

maxNonAdjacentSum([-4, -1, -9]);
// 0
```
