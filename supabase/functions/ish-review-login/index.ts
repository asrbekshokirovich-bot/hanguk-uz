// ish-review-login — App Review's sign-in for HanPyol (2026-12-02).
//
// Body: { phone, code }. When they are ISH_REVIEW_PHONE and ISH_REVIEW_CODE
// (Supabase → Edge Functions → Secrets, set by ish-appstore.yml), answers
// { token_hash } for the review account (the app calls auth.verifyOtp with
// it, as for the Telegram sign-in); anything else is 401. The review account
// holds no real person's data.
//
// verify_jwt = false (config.toml): nobody is signed in yet.
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { corsHeaders } from "../_shared/cors.ts";
import { serviceKey } from "../_shared/keys.ts";
import { digits, isReview, REVIEW_EMAIL } from "./login.ts";

const cors = { ...corsHeaders, "Access-Control-Allow-Methods": "POST, OPTIONS" };
const json = (status: number, body: unknown) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json(405, { error: "METHOD" });
  let body: { phone?: unknown; code?: unknown };
  try {
    body = await req.json();
  } catch {
    return json(400, { error: "INVALID" });
  }
  const reviewPhone = Deno.env.get("ISH_REVIEW_PHONE") ?? "";
  if (!isReview(body.phone, body.code, reviewPhone, (Deno.env.get("ISH_REVIEW_CODE") ?? "").trim())) {
    // A slow «no» makes guessing the code impractical.
    await new Promise((r) => setTimeout(r, 1500));
    return json(401, { error: "CODE_INVALID" });
  }
  const admin = createClient(Deno.env.get("SUPABASE_URL")!, serviceKey(), {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  // The review account: made once (an «already registered» answer is fine).
  await admin.auth.admin.createUser({
    email: REVIEW_EMAIL,
    email_confirm: true,
    phone: digits(reviewPhone),
    phone_confirm: true,
    user_metadata: { app: "hanguk_ish", name: "App Review" },
  });
  const { data, error } = await admin.auth.admin.generateLink({ type: "magiclink", email: REVIEW_EMAIL });
  if (error || !data?.properties?.hashed_token) {
    console.error("ish-review-login", error?.message);
    return json(500, { error: "SERVER" });
  }
  return json(200, { token_hash: data.properties.hashed_token });
});
