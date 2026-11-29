import { describe, expect, it } from "vitest";
import { compactRanges } from "./solution.js";

describe("compactRanges", () => {
  it("compacts runs and leaves isolated values alone", () => {
    expect(compactRanges([0, 1, 2, 4, 5, 7])).toEqual(["0->2", "4->5", "7"]);
  });

  it("handles negative numbers and a run ending at the final item", () => {
    expect(compactRanges([-3, -2, 0, 2, 3, 4])).toEqual(["-3->-2", "0", "2->4"]);
  });

  it("handles empty and single-value inputs", () => {
    expect(compactRanges([])).toEqual([]);
    expect(compactRanges([12])).toEqual(["12"]);
  });

  it("does not mutate the input", () => {
    const numbers = [-1, 0, 1, 4];
    const original = structuredClone(numbers);

    compactRanges(numbers);

    expect(numbers).toEqual(original);
  });
});
