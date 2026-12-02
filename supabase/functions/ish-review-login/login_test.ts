import { assert, assertFalse } from "jsr:@std/assert@1";
import { isReview, sameCode } from "./login.ts";

Deno.test("only the review phone with the review code passes", () => {
  assert(isReview("+82 10-2026-1202", "123456", "821020261202", "123456"));
  assertFalse(isReview("821020261202", "123457", "821020261202", "123456"));
  assertFalse(isReview("821099999999", "123456", "821020261202", "123456"));
});

Deno.test("nothing passes when it is not configured", () => {
  assertFalse(isReview("821020261202", "", "821020261202", ""));
  assertFalse(isReview("", "123456", "", "123456"));
  assertFalse(sameCode("", ""));
});
