import { describe, expect, it } from "vitest";
import { firstMissingPositive } from "./solution.js";

describe("firstMissingPositive", () => {
  it("finds a gap after a short run", () => {
    expect(firstMissingPositive([1, 2, 0])).toBe(3);
    expect(firstMissingPositive([1, 1, 2, 4])).toBe(3);
  });

  it("ignores negative values while finding an internal gap", () => {
    expect(firstMissingPositive([3, 4, -1, 1])).toBe(2);
    expect(firstMissingPositive([-5, -2, 2, 3])).toBe(1);
  });

  it("handles empty and gap-free prefixes", () => {
    expect(firstMissingPositive([])).toBe(1);
    expect(firstMissingPositive([7, 8, 9, 11, 12])).toBe(1);
    expect(firstMissingPositive([2, 3, 1])).toBe(4);
  });

  it("does not mutate its input", () => {
    const values = [3, 4, -1, 1];
    firstMissingPositive(values);
    expect(values).toEqual([3, 4, -1, 1]);
  });
});
