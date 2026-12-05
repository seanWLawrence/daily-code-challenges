import { describe, expect, it } from "vitest";
import { minSubarrayLength } from "./solution.js";

describe("minSubarrayLength", () => {
  it("finds the shortest qualifying window", () => {
    expect(minSubarrayLength(7, [2, 3, 1, 2, 4, 3])).toBe(2);
    expect(minSubarrayLength(11, [1, 2, 3, 4, 5])).toBe(3);
  });

  it("handles a one-value window and an exact sum", () => {
    expect(minSubarrayLength(4, [1, 4, 4])).toBe(1);
    expect(minSubarrayLength(6, [1, 2, 3, 1, 1])).toBe(3);
  });

  it("returns zero when no window qualifies", () => {
    expect(minSubarrayLength(15, [1, 2, 3, 4])).toBe(0);
    expect(minSubarrayLength(1, [])).toBe(0);
  });

  it("does not mutate the input", () => {
    const values = [2, 3, 1, 2, 4, 3];
    minSubarrayLength(7, values);
    expect(values).toEqual([2, 3, 1, 2, 4, 3]);
  });
});
