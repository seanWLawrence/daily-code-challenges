# Compact integer ranges

Implement `compactRanges`. Given a sorted array of distinct integers, return a list of inclusive ranges that covers every number exactly once.

- A range containing one number is written as that number, such as `"7"`.
- A range containing two or more consecutive numbers is written `"start->end"`, such as `"3->5"`.
- Return an empty array for an empty input.
- Do not mutate `numbers`.

```sh
npm test
```

## Examples

```ts
compactRanges([0, 1, 2, 4, 5, 7]);
// ["0->2", "4->5", "7"]

compactRanges([-3, -2, 0, 2, 3, 4]);
// ["-3->-2", "0", "2->4"]

compactRanges([]);
// []
```
