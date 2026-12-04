import { describe, expect, it } from "vitest";
import { topKFrequent } from "./solution.js";

describe("topKFrequent", () => {
  it("returns the most frequent values in frequency order", () => {
    expect(topKFrequent([1, 1, 1, 2, 2, 3], 2)).toEqual([1, 2]);
    expect(topKFrequent([-1, -1, 0, 0, 0, 2], 2)).toEqual([0, -1]);
  });

  it("uses the smaller value to break frequency ties", () => {
    expect(topKFrequent([4, 4, 2, 2, 1, 1], 3)).toEqual([1, 2, 4]);
    expect(topKFrequent([10, 10, -3, -3, 7], 2)).toEqual([-3, 10]);
  });

  it("handles a single requested value", () => {
    expect(topKFrequent([5, 5, 4, 4, 4], 1)).toEqual([4]);
  });

  it("does not mutate its input", () => {
    const values = [3, 1, 3, 2, 2, 2];
    topKFrequent(values, 2);
    expect(values).toEqual([3, 1, 3, 2, 2, 2]);
  });
});
