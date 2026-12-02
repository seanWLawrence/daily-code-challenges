import { describe, expect, it } from "vitest";
import { maxNonAdjacentSum } from "./solution.js";

describe("maxNonAdjacentSum", () => {
  it("finds the best combination across a longer list", () => {
    expect(maxNonAdjacentSum([3, 2, 7, 10])).toBe(13);
    expect(maxNonAdjacentSum([2, 1, 4, 9])).toBe(11);
  });

  it("allows values at both ends", () => {
    expect(maxNonAdjacentSum([5, 1, 1, 5])).toBe(10);
  });

  it("can choose no values", () => {
    expect(maxNonAdjacentSum([-4, -1, -9])).toBe(0);
    expect(maxNonAdjacentSum([])).toBe(0);
  });

  it("does not mutate its input", () => {
    const values = [4, 2, 3, 1];
    maxNonAdjacentSum(values);
    expect(values).toEqual([4, 2, 3, 1]);
  });
});
