# Minimum meeting rooms

Implement `minimumMeetingRooms`. Given a list of meetings with `start` and `end` times, return the smallest number of rooms needed so that no overlapping meetings share a room.

- A meeting ending at time `t` can use the same room as one starting at time `t`.
- Times are non-negative integers, and every meeting has `start < end`.
- Do not mutate the input array or its meeting objects.
- Return `0` for an empty list.

```sh
npm test
```

## Examples

```ts
minimumMeetingRooms([
  { start: 0, end: 30 },
  { start: 5, end: 10 },
  { start: 15, end: 20 }
]);
// 2

minimumMeetingRooms([
  { start: 1, end: 4 },
  { start: 4, end: 6 },
  { start: 6, end: 8 }
]);
// 1
```

The order of meetings is arbitrary. Consider overlaps across the whole schedule, not just neighboring entries in the input.
