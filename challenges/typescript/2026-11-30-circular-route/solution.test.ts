import { describe, expect, it } from "vitest";
import { startingStation } from "./solution.js";

describe("startingStation", () => {
  it("finds a start after an unaffordable stretch", () => {
    expect(startingStation([1, 2, 3, 4, 5], [3, 4, 5, 1, 2])).toBe(3);
  });

  it("returns -1 when the total fuel cannot cover the route", () => {
    expect(startingStation([2, 3, 4], [3, 4, 3])).toBe(-1);
  });

  it("handles an exactly balanced one-station route and an empty route", () => {
    expect(startingStation([5], [5])).toBe(0);
    expect(startingStation([], [])).toBe(-1);
  });

  it("does not mutate either input", () => {
    const fuel = [4, 1, 2];
    const cost = [2, 2, 3];
    const originalFuel = structuredClone(fuel);
    const originalCost = structuredClone(cost);

    startingStation(fuel, cost);

    expect(fuel).toEqual(originalFuel);
    expect(cost).toEqual(originalCost);
  });
});
