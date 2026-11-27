import { describe, expect, it } from "vitest";
import { smallestRange } from "./solution.js";

describe("smallestRange", () => {
  it("finds the classic narrowest range", () => {
    expect(
      smallestRange([
        [4, 10, 15, 24, 26],
        [0, 9, 12, 20],
        [5, 18, 22, 30]
      ])
    ).toEqual([20, 24]);
  });

  it("breaks equal-width ties with the smaller start", () => {
    expect(smallestRange([[1, 5], [2, 6], [3, 7]])).toEqual([1, 3]);
  });

  it("handles duplicates and negative values", () => {
    expect(smallestRange([[-5, -1, 4], [-3, 4], [0, 4, 8]])).toEqual([4, 4]);
  });

  it("does not mutate its inputs and handles one list", () => {
    const lists = [[2, 9, 12]];
    const original = structuredClone(lists);

    expect(smallestRange(lists)).toEqual([2, 2]);
    expect(lists).toEqual(original);
  });
});
