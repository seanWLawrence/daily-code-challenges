# First missing positive

Implement `firstMissingPositive`. Given an array of integers, return the smallest positive integer that does not appear in the array.

- Return `1` for an empty array or when `1` is absent.
- Values that are zero or negative do not affect the answer.
- Do not mutate the input array.
- Aim for linear time. You may use additional memory.

```sh
npm test
```

## Examples

```ts
firstMissingPositive([1, 2, 0]);
// 3

firstMissingPositive([3, 4, -1, 1]);
// 2

firstMissingPositive([7, 8, 9, 11, 12]);
// 1
```
