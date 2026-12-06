// Buying puyl in the HanPyol bot (2026-12-06): the pure parts — the texts,
// the buttons and the button data. index.ts talks to Telegram and the
// database. The phone apps never point here (App Store / Google Play rules);
// only the bot and the mini app sell puyl.

export type Lang = "uz" | "ru";
export const lang = (code: string): Lang => (code === "ru" ? "ru" : "uz");

export interface Pack {
  pyols: number;
  won: number;
}
export interface Order {
  id: string;
  code: string;
  pyols: number;
  amount_won: number;
  status: string;
}
export type Settings = Record<string, string | undefined>;

/** Google Play now; the App Store once Apple has approved HanPyol. */
export const PLAY_URL = "https://play.google.com/store/apps/details?id=uz.hanguk.ish";

const won = (n: number) => `${n.toLocaleString("en-US").replace(/,/g, " ")} ₩`;
const esc = (s: string) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");

const T = {
  uz: {
    download: "📱 Ilovani yuklab olish",
    play: "Android — Google Play",
    appStore: "iPhone — App Store",
    open: "🌐 Telegram'da ochish",
    appText: "HanPyol ilovasi 👇\n\nTelefonga o'rnating yoki shu yerning o'zida, Telegram'da oching.",
    linkAsk:
      "Puyl olish uchun HanPyol akkauntingizni topishimiz kerak.\n\nPastdagi «📞 Raqamni yuborish» tugmasini bosing — ilovada ro'yxatdan o'tgan raqamingiz bilan.",
    linkButton: "📞 Raqamni yuborish",
    linkNotYours: "Iltimos, o'zingizning raqamingizni tugma orqali yuboring.",
    linkNone:
      "Bu raqam bilan HanPyol akkaunti topilmadi.\n\nAvval ilovada ro'yxatdan o'ting (ro'yxatdan o'tganda 90 P bepul), so'ng /puyl ni qayta bosing.",
    linked: "✅ Akkauntingiz ulandi. Endi /puyl orqali puyl olishingiz mumkin.",
    packs: (balance: number) => `💰 Balansingiz: <b>${balance} P</b>\n\nQaysi paketni olasiz?`,
    noBank: (contact: string) =>
      `To'lov ma'lumotlari tez orada qo'shiladi.${contact ? `\nSavollar uchun: ${esc(contact)}` : ""}`,
    order: (o: Order, s: Settings) =>
      `🧾 Buyurtma <b>${o.code}</b>\n${o.pyols} P — <b>${won(o.amount_won)}</b>\n\n` +
      `🏦 ${esc(s.bank_name ?? "")}\nHisob: <code>${esc(s.bank_account ?? "")}</code>\nEgasi: ${esc(s.bank_holder ?? "")}\n\n` +
      `❗ O'tkazmada yuboruvchi ismi (입금자명) o'rniga <b>${o.code}</b> kodini yozing.\n\n` +
      `To'lagach, «✅ To'ladim» tugmasini bosing. Chek rasmini shu yerga yuborsangiz, tezroq tasdiqlaymiz.\nBuyurtma 24 soat amal qiladi.`,
    paidButton: "✅ To'ladim",
    paid: (code: string) => `⏳ Rahmat! ${code} buyurtmangizni xodimlarimiz tekshiryapti. Puyl tushishi bilan xabar beramiz.`,
    receipt: (code: string) => `🧾 Chek ${code} buyurtmasiga qo'shildi.`,
    noOrder: "Ochiq buyurtma yo'q. Puyl olish uchun /puyl ni bosing.",
    tooMany: "Sizda 3 ta ochiq buyurtma bor. Avval ularni to'lang yoki 24 soat kuting.",
    expired: "Bu buyurtma muddati o'tgan. /puyl orqali yangisini yarating.",
    rejected: (code: string, why: string) => `❌ ${code} buyurtmasi qabul qilinmadi.\nSabab: ${why}\n\nSavol bo'lsa, shu yerga yozing.`,
    help: (contact: string) =>
      "ℹ️ HanPyol bot\n\n/start — boshlash\n/app — ilovani yuklab olish yoki ochish\n/puyl — puyl olish\n/yordam — yordam" +
      (contact ? `\n\nSavollar uchun: ${esc(contact)}` : ""),
    error: "Xatolik yuz berdi. Birozdan keyin qayta urinib ko'ring.",
  },
  ru: {
    download: "📱 Скачать приложение",
    play: "Android — Google Play",
    appStore: "iPhone — App Store",
    open: "🌐 Открыть в Telegram",
    appText: "Приложение HanPyol 👇\n\nУстановите на телефон или откройте прямо здесь, в Telegram.",
    linkAsk:
      "Чтобы купить пюль, нам нужно найти ваш аккаунт HanPyol.\n\nНажмите кнопку «📞 Отправить номер» ниже — номер, с которым вы зарегистрировались в приложении.",
    linkButton: "📞 Отправить номер",
    linkNotYours: "Пожалуйста, отправьте свой номер кнопкой.",
    linkNone:
      "Аккаунт HanPyol с этим номером не найден.\n\nСначала зарегистрируйтесь в приложении (при регистрации 90 P бесплатно), затем снова нажмите /puyl.",
    linked: "✅ Аккаунт подключён. Теперь можно купить пюль через /puyl.",
    packs: (balance: number) => `💰 Ваш баланс: <b>${balance} P</b>\n\nКакой пакет возьмёте?`,
    noBank: (contact: string) =>
      `Платёжные данные скоро появятся.${contact ? `\nВопросы: ${esc(contact)}` : ""}`,
    order: (o: Order, s: Settings) =>
      `🧾 Заказ <b>${o.code}</b>\n${o.pyols} P — <b>${won(o.amount_won)}</b>\n\n` +
      `🏦 ${esc(s.bank_name ?? "")}\nСчёт: <code>${esc(s.bank_account ?? "")}</code>\nПолучатель: ${esc(s.bank_holder ?? "")}\n\n` +
      `❗ В переводе вместо имени отправителя (입금자명) укажите код <b>${o.code}</b>.\n\n` +
      `После оплаты нажмите «✅ Я оплатил». Пришлите сюда фото чека — так проверим быстрее.\nЗаказ действует 24 часа.`,
    paidButton: "✅ Я оплатил",
    paid: (code: string) => `⏳ Спасибо! Сотрудники проверяют заказ ${code}. Сообщим, как только пюль поступят.`,
    receipt: (code: string) => `🧾 Чек добавлен к заказу ${code}.`,
    noOrder: "Открытых заказов нет. Чтобы купить пюль, нажмите /puyl.",
    tooMany: "У вас уже 3 открытых заказа. Сначала оплатите их или подождите 24 часа.",
    expired: "Срок заказа истёк. Создайте новый через /puyl.",
    rejected: (code: string, why: string) => `❌ Заказ ${code} не принят.\nПричина: ${why}\n\nЕсли есть вопросы, напишите сюда.`,
    help: (contact: string) =>
      "ℹ️ Бот HanPyol\n\n/start — начать\n/app — скачать или открыть приложение\n/puyl — купить пюль\n/yordam — помощь" +
      (contact ? `\n\nВопросы: ${esc(contact)}` : ""),
    error: "Произошла ошибка. Попробуйте чуть позже.",
  },
} as const;
export const texts = (l: Lang) => T[l];

/** Why the staff rejected, as the buttons offer it (index = button data). */
export const REJECT_REASONS: Record<Lang, string[]> = {
  uz: ["Pul kelmadi", "Summa noto'g'ri", "Kod yozilmagan"],
  ru: ["Деньги не поступили", "Неверная сумма", "Код не указан"],
};

/** The bot's command, without the @bot part and arguments. */
export function command(text: string): string | null {
  const m = /^\/([a-z]+)(?:@\w+)?(?:\s|$)/i.exec(text.trim());
  return m ? m[1].toLowerCase() : null;
}

/** The download and open buttons. [appStoreUrl] empty: no App Store button yet. */
export function appButtons(l: Lang, miniAppUrl: string, appStoreUrl: string) {
  const t = texts(l);
  const rows: unknown[][] = [[{ text: t.play, url: PLAY_URL }]];
  if (appStoreUrl) rows.push([{ text: t.appStore, url: appStoreUrl }]);
  rows.push([{ text: t.open, web_app: { url: miniAppUrl } }]);
  return { inline_keyboard: rows };
}

export const contactKeyboard = (l: Lang) => ({
  keyboard: [[{ text: texts(l).linkButton, request_contact: true }]],
  resize_keyboard: true,
  one_time_keyboard: true,
});

export function packButtons(packs: Pack[]) {
  return { inline_keyboard: packs.map((p) => [{ text: `${p.pyols} P — ${won(p.won)}`, callback_data: `buy:${p.pyols}` }]) };
}

export const paidButton = (l: Lang, orderId: string) => ({
  inline_keyboard: [[{ text: texts(l).paidButton, callback_data: `paid:${orderId}` }]],
});

/** Whether the bank account is set in the CRM (else there is nothing to pay to). */
export const hasBank = (s: Settings) => Boolean(s.bank_account && s.bank_holder);

// ---------------------------------------------------------------------
// The staff group
// ---------------------------------------------------------------------
export interface Card extends Order {
  first_name?: string | null;
  last_name?: string | null;
  phone?: string | null;
}
export interface Who {
  id: number;
  username?: string;
  first_name?: string;
}
export const whoName = (w: Who) => (w.username ? `@${w.username}` : `${w.first_name ?? "?"} (${w.id})`);

export function staffCard(c: Card, from: Who) {
  const name = [c.first_name, c.last_name].filter(Boolean).join(" ") || "—";
  return (
    `💰 <b>Puyl so'rovi ${c.code}</b>\n${c.pyols} P — <b>${won(c.amount_won)}</b>\n\n` +
    `👤 ${esc(name)}${c.phone ? `, ${esc(c.phone)}` : ""}\nTelegram: ${esc(whoName(from))}\n\n` +
    `Bankda «${c.code}» nomli ${won(c.amount_won)} o'tkazmani tekshiring.`
  );
}

export const staffButtons = (orderId: string) => ({
  inline_keyboard: [[
    { text: "✅ Tasdiqlash", callback_data: `ok:${orderId}` },
    { text: "❌ Rad etish", callback_data: `no:${orderId}` },
  ]],
});

export const rejectButtons = (orderId: string) => ({
  inline_keyboard: [
    ...REJECT_REASONS.uz.map((r, i) => [{ text: r, callback_data: `no:${orderId}:${i}` }]),
    [{ text: "⬅️ Orqaga", callback_data: `back:${orderId}` }],
  ],
});

export type Action =
  | { kind: "buy"; pyols: number }
  | { kind: "paid" | "ok" | "back"; id: string }
  | { kind: "no"; id: string; reason: number | null };

const UUID = "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}";

/** A button's data, or null for anything else. */
export function action(data: string): Action | null {
  let m = /^buy:(\d{1,4})$/.exec(data);
  if (m) return { kind: "buy", pyols: Number(m[1]) };
  m = new RegExp(`^(paid|ok|back):(${UUID})$`).exec(data);
  if (m) return { kind: m[1] as "paid" | "ok" | "back", id: m[2] };
  m = new RegExp(`^no:(${UUID})(?::([0-2]))?$`).exec(data);
  if (m) return { kind: "no", id: m[1], reason: m[2] === undefined ? null : Number(m[2]) };
  return null;
}
