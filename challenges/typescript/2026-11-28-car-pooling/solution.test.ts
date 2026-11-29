import { describe, expect, it } from "vitest";
import { canCarPool } from "./solution.js";

describe("canCarPool", () => {
  it("rejects overlapping trips that exceed capacity", () => {
    expect(canCarPool([[2, 1, 5], [3, 3, 7]], 4)).toBe(false);
  });

  it("processes a dropoff before a pickup at the same location", () => {
    expect(canCarPool([[2, 1, 5], [3, 5, 7]], 3)).toBe(true);
  });

  it("handles several changes at one location", () => {
    expect(canCarPool([[3, 2, 6], [2, 4, 6], [4, 6, 8], [1, 6, 9]], 5)).toBe(true);
    expect(canCarPool([[3, 2, 6], [2, 4, 6], [5, 6, 8]], 5)).toBe(true);
  });

  it("does not mutate trips and accepts no trips", () => {
    const trips: [number, number, number][] = [[1, 0, 4], [2, 2, 6]];
    const original = structuredClone(trips);

    expect(canCarPool(trips, 3)).toBe(true);
    expect(trips).toEqual(original);
    expect(canCarPool([], 0)).toBe(true);
  });
});
