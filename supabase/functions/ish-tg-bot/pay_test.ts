import { assertEquals } from "jsr:@std/assert@1";
import { action, appButtons, command, hasBank, packButtons, staffCard, texts } from "./pay.ts";

Deno.test("commands, with or without the bot's name", () => {
  assertEquals(command("/puyl"), "puyl");
  assertEquals(command("/puyl@hanpyolbot"), "puyl");
  assertEquals(command("/start ABCD"), "start");
  assertEquals(command("puyl"), null);
});

Deno.test("button data: only what the bot itself makes", () => {
  const id = "0f0e8a3c-1b2c-4d5e-8f90-123456789abc";
  assertEquals(action("buy:30"), { kind: "buy", pyols: 30 });
  assertEquals(action(`paid:${id}`), { kind: "paid", id });
  assertEquals(action(`ok:${id}`), { kind: "ok", id });
  assertEquals(action(`no:${id}`), { kind: "no", id, reason: null });
  assertEquals(action(`no:${id}:2`), { kind: "no", id, reason: 2 });
  assertEquals(action(`no:${id}:7`), null);
  assertEquals(action("ok:'; drop"), null);
  assertEquals(action("buy:abc"), null);
});

Deno.test("packs and the order message", () => {
  assertEquals(packButtons([{ pyols: 30, won: 3300 }]).inline_keyboard[0][0], { text: "30 P — 3 300 ₩", callback_data: "buy:30" });
  const o = { id: "x", code: "HP4K7Q", pyols: 30, amount_won: 3300, status: "unpaid" };
  const msg = texts("uz").order(o, { bank_name: "하나은행", bank_account: "123-45", bank_holder: "김<b>" });
  assertEquals(msg.includes("<b>HP4K7Q</b>"), true);
  assertEquals(msg.includes("김&lt;b&gt;"), true, "staff-typed text is escaped");
  assertEquals(hasBank({ bank_account: "1", bank_holder: "" }), false);
});

Deno.test("download buttons: no App Store button until it is approved", () => {
  assertEquals(appButtons("uz", "https://m", "").inline_keyboard.length, 2);
  assertEquals(appButtons("ru", "https://m", "https://apps.apple.com/app/id1").inline_keyboard.length, 3);
});

Deno.test("the staff card names the code, the sum and who", () => {
  const card = staffCard({ id: "x", code: "HP4K7Q", pyols: 100, amount_won: 9900, status: "pending", first_name: "Aziz",
    last_name: "Karimov", phone: "821000000001" }, { id: 5, username: "aziz" });
  assertEquals(card.includes("HP4K7Q") && card.includes("9 900 ₩") && card.includes("@aziz"), true);
});
