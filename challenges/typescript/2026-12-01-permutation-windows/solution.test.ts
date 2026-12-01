import { describe, expect, it } from "vitest";
import { permutationStarts } from "./solution.js";

describe("permutationStarts", () => {
  it("finds separated anagram windows", () => {
    expect(permutationStarts("abc", "cbaebabacd")).toEqual([0, 6]);
  });

  it("includes overlapping windows", () => {
    expect(permutationStarts("aa", "aaaa")).toEqual([0, 1, 2]);
  });

  it("distinguishes repeated character counts", () => {
    expect(permutationStarts("aab", "abacaba")).toEqual([0, 4]);
  });

  it("returns no matches for empty or oversized patterns", () => {
    expect(permutationStarts("", "abc")).toEqual([]);
    expect(permutationStarts("abcd", "abc")).toEqual([]);
  });
});
