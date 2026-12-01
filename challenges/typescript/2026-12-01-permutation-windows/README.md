# Find permutation windows

Implement `permutationStarts`. Given a `pattern` and `text`, return the zero-based starting indexes of every substring of `text` that is a permutation (an anagram) of `pattern`.

- Matching is case-sensitive.
- Overlapping matches count.
- Return an empty array if `pattern` is empty or longer than `text`.
- Treat each JavaScript string index as a character position; the tests use ASCII input.
- Do not mutate any input.

```sh
npm test
```

## Examples

```ts
permutationStarts("ab", "cbaebabacd");
// [1, 4, 5, 6]

permutationStarts("abc", "cbaebabacd");
// [0, 6]

permutationStarts("aa", "aaaa");
// [0, 1, 2]
```
