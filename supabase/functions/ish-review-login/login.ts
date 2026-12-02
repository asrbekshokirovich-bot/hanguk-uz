// The App Review sign-in (2026-12-02): Apple's reviewer cannot receive our
// SMS, so one fixed phone number (ISH_REVIEW_PHONE) signs in with a fixed
// code (ISH_REVIEW_CODE) instead. It only ever opens the dedicated review
// account (REVIEW_EMAIL), never a real person's.

export const REVIEW_EMAIL = "app-review@review.hanguk.uz";

export const digits = (s: unknown) => String(s ?? "").replace(/\D/g, "");

/** Equal strings, compared in constant time. */
export function sameCode(a: string, b: string): boolean {
  if (a.length !== b.length || a.length === 0) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

/** Whether this phone and code are the review ones (both configured). */
export function isReview(phone: unknown, code: unknown, reviewPhone: string, reviewCode: string): boolean {
  if (!digits(reviewPhone) || !/^\d{6}$/.test(reviewCode)) return false;
  return digits(phone) === digits(reviewPhone) && sameCode(String(code ?? "").trim(), reviewCode);
}
