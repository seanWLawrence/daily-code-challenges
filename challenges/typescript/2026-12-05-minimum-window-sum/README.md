# Minimum window sum

Implement `minSubarrayLength`. Given an array of **non-negative** integers and a positive target, return the length of the shortest contiguous subarray whose sum is at least the target.

- Return `0` if no contiguous subarray reaches the target.
- A window may contain one value.
- Do not mutate the input array.
- Aim for `O(n)` time, where `n` is the length of `values`.

```sh
npm test
```

## Examples

```ts
minSubarrayLength(7, [2, 3, 1, 2, 4, 3]);
// 2, from [4, 3]

minSubarrayLength(4, [1, 4, 4]);
// 1

minSubarrayLength(15, [1, 2, 3, 4]);
// 0
```
