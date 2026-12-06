// deno-lint-ignore-file no-explicit-any
// ish-tg-bot — the HanPyol bot's webhook (2026-11-27; buying puyl 2026-12-06).
//
// In a private chat:
//   /start [code]  the greeting: open the mini app (with the invite code), or
//                  install the app (Google Play; the App Store once approved)
//   /app           the same buttons
//   /puyl          buy puyl: link the Telegram account by the shared phone
//                  number (once), pick a pack, get the bank details and the
//                  order code, «To'ladim»; a photo after that is the receipt
//   /yordam        help
// In the staff group (ISH_PAY_CHAT_ID): each paid order with «Tasdiqlash» /
// «Rad etish»; only the group's admins can tap them. Approved puyl reach the
// worker with the usual notice (ish-push tells them here too).
//
// Secrets: TELEGRAM_HANPYOL_BOT_TOKEN (as ish-telegram-auth); ISH_PAY_CHAT_ID
// (the staff group, set by ish-tg-web.yml); ISH_APP_STORE_URL (once Apple has
// approved HanPyol; until then no App Store button). The bank details are the
// CRM's payment settings, never here.
// The webhook is set by .github/workflows/ish-tg-web.yml with secret_token =
// webhookSecret(token); a request without it is refused.
// verify_jwt = false (config.toml): Telegram calls without a Supabase key.
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { serviceKey } from "../_shared/keys.ts";
import { reply, webhookSecret } from "./bot.ts";
import {
  action,
  appButtons,
  type Card,
  command,
  contactKeyboard,
  hasBank,
  type Lang,
  lang,
  type Order,
  type Pack,
  packButtons,
  paidButton,
  REJECT_REASONS,
  rejectButtons,
  type Settings,
  staffButtons,
  staffCard,
  texts,
  type Who,
  whoName,
} from "./pay.ts";

const BOT_TOKEN = Deno.env.get("TELEGRAM_HANPYOL_BOT_TOKEN") ?? "";
const APP_URL = Deno.env.get("ISH_MINI_APP_URL") || "https://hanpyol-tg.vercel.app";
const APP_STORE_URL = Deno.env.get("ISH_APP_STORE_URL") ?? "";
const PAY_CHAT = Number(Deno.env.get("ISH_PAY_CHAT_ID") ?? "") || 0;

const db = () =>
  createClient(Deno.env.get("SUPABASE_URL")!, serviceKey(), { auth: { persistSession: false, autoRefreshToken: false } })
    .schema("ish");

async function tg(method: string, body: Record<string, unknown>): Promise<Record<string, unknown> | null> {
  const res = await fetch(`https://api.telegram.org/bot${BOT_TOKEN}/${method}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
    signal: AbortSignal.timeout(10_000),
  });
  const json = await res.json().catch(() => null);
  if (!res.ok || !json?.ok) {
    console.error("ish-tg-bot", method, res.status, JSON.stringify(json).slice(0, 300));
    return null;
  }
  return json.result ?? {};
}

const send = (chatId: number, text: string, markup?: unknown) =>
  tg("sendMessage", { chat_id: chatId, text, parse_mode: "HTML", ...(markup ? { reply_markup: markup } : {}) });

/** A database call; null and a log line when it fails, the error code when it is ours. */
async function rpc<T>(name: string, args: Record<string, unknown>): Promise<{ data: T | null; code: string | null }> {
  const { data, error } = await db().rpc(name, args);
  if (error) {
    const code = /\b(NOT_FOUND|INVALID|TOO_MANY|EXPIRED|ALREADY_DECIDED)\b/.exec(error.message)?.[1] ?? null;
    if (!code) console.error("ish-tg-bot rpc", name, error.message);
    return { data: null, code: code ?? "SERVER" };
  }
  return { data: data as T, code: null };
}

const settingsOf = (info: { settings?: Settings } | null): Settings => info?.settings ?? {};

// ---------------------------------------------------------------------
// The person
// ---------------------------------------------------------------------
async function buyStart(chatId: number, from: Who, l: Lang) {
  const t = texts(l);
  const { data: worker } = await rpc<string | null>("bot_worker", { p_telegram_id: from.id });
  if (!worker) {
    await send(chatId, t.linkAsk, contactKeyboard(l));
    return;
  }
  const { data: info } = await rpc<{ packs: Pack[]; settings: Settings; balance: number }>("bot_topup_info", {
    p_worker: worker,
  });
  if (!info) return void await send(chatId, t.error);
  if (!hasBank(info.settings)) return void await send(chatId, t.noBank(info.settings.contact ?? ""));
  await send(chatId, t.packs(info.balance), packButtons(info.packs));
}

async function onContact(chatId: number, from: Who, l: Lang, contact: { user_id?: number; phone_number?: string }) {
  const t = texts(l);
  if (contact.user_id !== from.id) return void await send(chatId, t.linkNotYours, contactKeyboard(l));
  const { data: worker, code } = await rpc<string | null>("bot_link_telegram", {
    p_telegram_id: from.id,
    p_phone: contact.phone_number ?? "",
  });
  if (code) return void await send(chatId, t.error, { remove_keyboard: true });
  if (!worker) {
    await send(chatId, t.linkNone, { remove_keyboard: true });
    await send(chatId, t.appText, appButtons(l, APP_URL, APP_STORE_URL));
    return;
  }
  await send(chatId, t.linked, { remove_keyboard: true });
  await buyStart(chatId, from, l);
}

async function onBuy(chatId: number, from: Who, l: Lang, pyols: number) {
  const t = texts(l);
  const { data: worker } = await rpc<string | null>("bot_worker", { p_telegram_id: from.id });
  if (!worker) return void await send(chatId, t.linkAsk, contactKeyboard(l));
  const { data: info } = await rpc<{ settings: Settings }>("bot_topup_info", { p_worker: worker });
  if (!hasBank(settingsOf(info))) return void await send(chatId, t.noBank(settingsOf(info).contact ?? ""));
  const { data: order, code } = await rpc<Order>("start_topup_for", { p_worker: worker, p_pyols: pyols });
  if (code === "TOO_MANY") return void await send(chatId, t.tooMany);
  if (!order) return void await send(chatId, t.error);
  await send(chatId, t.order(order, settingsOf(info)), paidButton(l, order.id));
}

async function onPaid(chatId: number, from: Who, l: Lang, orderId: string) {
  const t = texts(l);
  const { data: worker } = await rpc<string | null>("bot_worker", { p_telegram_id: from.id });
  if (!worker) return void await send(chatId, t.linkAsk, contactKeyboard(l));
  const { data: order, code } = await rpc<Order>("topup_paid_for", {
    p_worker: worker,
    p_request: orderId,
    p_alert: !PAY_CHAT, // no staff group yet: the usual staff alert
  });
  if (code === "EXPIRED") return void await send(chatId, t.expired);
  if (!order) return void await send(chatId, t.error);
  if (PAY_CHAT && order.status === "pending") {
    const { data: card } = await rpc<Card>("bot_topup_card", { p_request: orderId });
    if (card) await tg("sendMessage", { chat_id: PAY_CHAT, text: staffCard(card, from), parse_mode: "HTML", reply_markup: staffButtons(orderId) });
  }
  await send(chatId, t.paid(order.code));
}

/** A photo after «To'ladim»: the receipt for the newest order waiting for the staff. */
async function onPhoto(chatId: number, from: Who, l: Lang, messageId: number) {
  const t = texts(l);
  const { data: worker } = await rpc<string | null>("bot_worker", { p_telegram_id: from.id });
  if (!worker) return false;
  const { data: info } = await rpc<{ open: Order[] }>("bot_topup_info", { p_worker: worker });
  const order = info?.open?.find((o) => o.status === "pending") ?? info?.open?.[0];
  if (!order) return void await send(chatId, t.noOrder);
  if (PAY_CHAT) {
    await tg("copyMessage", {
      chat_id: PAY_CHAT,
      from_chat_id: chatId,
      message_id: messageId,
      caption: `🧾 Chek · ${order.code} · ${order.pyols} P · ${whoName(from)}`,
    });
  }
  await send(chatId, t.receipt(order.code));
}

async function onPrivate(msg: Record<string, any>) {
  const chatId: number = msg.chat.id;
  const from: Who = msg.from ?? { id: chatId };
  const l = lang(String(msg.from?.language_code ?? ""));
  const t = texts(l);
  if (msg.contact) return onContact(chatId, from, l, msg.contact);
  if (msg.photo || (msg.document && String(msg.document.mime_type ?? "").startsWith("image/"))) {
    return onPhoto(chatId, from, l, msg.message_id);
  }
  const text = String(msg.text ?? "");
  switch (command(text)) {
    case "puyl":
    case "pyol":
      return buyStart(chatId, from, l);
    case "app":
      return void await send(chatId, t.appText, appButtons(l, APP_URL, APP_STORE_URL));
    case "yordam":
    case "help": {
      const { data: info } = await rpc<{ settings: Settings }>("bot_topup_info", { p_worker: null });
      return void await send(chatId, t.help(settingsOf(info).contact ?? ""));
    }
    default: {
      const body = reply(chatId, text, String(msg.from?.language_code ?? ""), APP_URL, APP_STORE_URL);
      await tg("sendMessage", body);
    }
  }
}

// ---------------------------------------------------------------------
// The staff group
// ---------------------------------------------------------------------
async function isGroupAdmin(userId: number) {
  const m = await tg("getChatMember", { chat_id: PAY_CHAT, user_id: userId });
  return m?.status === "creator" || m?.status === "administrator";
}

async function onStaff(cb: Record<string, any>, act: NonNullable<ReturnType<typeof action>>) {
  const from: Who = cb.from;
  const msg = cb.message;
  const answer = (text: string) => tg("answerCallbackQuery", { callback_query_id: cb.id, text, show_alert: false });
  if (!(await isGroupAdmin(from.id))) return void await answer("Faqat guruh adminlari tasdiqlay oladi.");
  if (act.kind === "back") {
    await tg("editMessageReplyMarkup", { chat_id: PAY_CHAT, message_id: msg.message_id, reply_markup: staffButtons(act.id) });
    return void await answer("");
  }
  if (act.kind === "no" && act.reason === null) {
    await tg("editMessageReplyMarkup", { chat_id: PAY_CHAT, message_id: msg.message_id, reply_markup: rejectButtons(act.id) });
    return void await answer("Sababni tanlang");
  }
  const by = whoName(from);
  let result: string;
  if (act.kind === "ok") {
    const { data, code } = await rpc<{ pyols: number; balance: number }>("bot_approve_topup", { p_request: act.id, p_by: by });
    if (code === "ALREADY_DECIDED") return void await answer("Bu buyurtma allaqachon hal qilingan.");
    if (!data) return void await answer("Xatolik. Qayta urinib ko'ring.");
    result = `✅ Tasdiqlandi: ${by} · +${data.pyols} P`;
  } else if (act.kind === "no") {
    const why = REJECT_REASONS.uz[act.reason ?? 0];
    const { data: card } = await rpc<Card>("bot_topup_card", { p_request: act.id });
    const { data: worker, code } = await rpc<string>("bot_reject_topup", { p_request: act.id, p_by: by, p_note: why });
    if (code === "ALREADY_DECIDED") return void await answer("Bu buyurtma allaqachon hal qilingan.");
    if (!worker) return void await answer("Xatolik. Qayta urinib ko'ring.");
    result = `❌ Rad etildi: ${by} · ${why}`;
    // The worker's own reason (the usual notice says only that it was not accepted).
    const { data: chat } = await db().from("push_tokens").select("token").eq("user_id", worker).like("token", "tg:%").limit(1);
    const tgId = Number(String(chat?.[0]?.token ?? "").slice(3));
    if (tgId && card) {
      const idx = act.reason ?? 0;
      await send(tgId, texts("uz").rejected(card.code, REJECT_REASONS.uz[idx]));
    }
  } else {
    return void await answer("");
  }
  await tg("editMessageText", {
    chat_id: PAY_CHAT,
    message_id: msg.message_id,
    text: `${msg.text ?? ""}\n\n${result}`,
    reply_markup: { inline_keyboard: [] },
  });
  await answer(result);
}

async function onCallback(cb: Record<string, any>) {
  const act = action(String(cb.data ?? ""));
  const chat = cb.message?.chat;
  if (!act || !chat) return void await tg("answerCallbackQuery", { callback_query_id: cb.id });
  if (PAY_CHAT && chat.id === PAY_CHAT && (act.kind === "ok" || act.kind === "no" || act.kind === "back")) {
    return onStaff(cb, act);
  }
  if (chat.type !== "private") return void await tg("answerCallbackQuery", { callback_query_id: cb.id });
  const from: Who = cb.from;
  const l = lang(String(cb.from?.language_code ?? ""));
  await tg("answerCallbackQuery", { callback_query_id: cb.id });
  if (act.kind === "buy") return onBuy(chat.id, from, l, act.pyols);
  if (act.kind === "paid") {
    await tg("editMessageReplyMarkup", { chat_id: chat.id, message_id: cb.message.message_id, reply_markup: { inline_keyboard: [] } });
    return onPaid(chat.id, from, l, act.id);
  }
}

Deno.serve(async (req) => {
  if (req.method !== "POST" || !BOT_TOKEN) return new Response("ok");
  if (req.headers.get("X-Telegram-Bot-Api-Secret-Token") !== await webhookSecret(BOT_TOKEN)) {
    return new Response("forbidden", { status: 403 });
  }
  try {
    const update = await req.json();
    const msg = update?.message;
    if (update?.callback_query) {
      await onCallback(update.callback_query);
    } else if (msg?.chat?.type === "private" && typeof msg?.chat?.id === "number") {
      await onPrivate(msg);
    } else if (msg?.chat?.id && /^\/chatid\b/.test(String(msg.text ?? ""))) {
      // In the staff group: its id, for ISH_PAY_CHAT_ID.
      await send(msg.chat.id, `Chat ID: <code>${msg.chat.id}</code>`);
    }
  } catch (e) {
    console.error("ish-tg-bot", e);
  }
  // Always 200: Telegram would otherwise resend the same update.
  return new Response("ok");
});
