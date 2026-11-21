import { describe, expect, it } from "vitest";
import { longestBalancedSpan } from "./solution.js";

describe("longestBalancedSpan", () => {
  it("finds a balanced span that covers the whole input", () => {
    expect(longestBalancedSpan([0, 1, 0, 0, 1, 1])).toEqual({
      start: 0,
      end: 5,
      values: [0, 1, 0, 0, 1, 1]
    });
  });

  it("finds an internal span and breaks ties by earliest start", () => {
    expect(longestBalancedSpan([1, 1, 0, 1])).toEqual({
      start: 1,
      end: 2,
      values: [1, 0]
    });
    expect(longestBalancedSpan([0, 1, 1, 0, 1, 0])).toEqual({
      start: 0,
      end: 5,
      values: [0, 1, 1, 0, 1, 0]
    });
  });

  it("returns null when no non-empty balanced span exists", () => {
    expect(longestBalancedSpan([])).toBeNull();
    expect(longestBalancedSpan([0, 0, 0])).toBeNull();
    expect(longestBalancedSpan([1])).toBeNull();
  });

  it("does not mutate the input", () => {
    const values = [0, 1, 1, 0];
    longestBalancedSpan(values);
    expect(values).toEqual([0, 1, 1, 0]);
  });
});
