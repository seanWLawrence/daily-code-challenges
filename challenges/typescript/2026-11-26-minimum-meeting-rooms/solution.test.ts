import { describe, expect, it } from "vitest";
import { minimumMeetingRooms } from "./solution.js";

describe("minimumMeetingRooms", () => {
  it("counts overlapping meetings", () => {
    expect(
      minimumMeetingRooms([
        { start: 0, end: 30 },
        { start: 5, end: 10 },
        { start: 15, end: 20 }
      ])
    ).toBe(2);
  });

  it("reuses a room when one meeting ends as another starts", () => {
    expect(
      minimumMeetingRooms([
        { start: 6, end: 8 },
        { start: 1, end: 4 },
        { start: 4, end: 6 }
      ])
    ).toBe(1);
  });

  it("finds the peak number of simultaneous meetings", () => {
    expect(
      minimumMeetingRooms([
        { start: 5, end: 12 },
        { start: 0, end: 10 },
        { start: 8, end: 11 },
        { start: 10, end: 15 },
        { start: 13, end: 16 }
      ])
    ).toBe(3);
  });

  it("returns zero for no meetings and does not mutate inputs", () => {
    const meetings = [
      { start: 3, end: 7 },
      { start: 1, end: 5 }
    ];
    const original = structuredClone(meetings);

    expect(minimumMeetingRooms([])).toBe(0);
    minimumMeetingRooms(meetings);
    expect(meetings).toEqual(original);
  });
});
