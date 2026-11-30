/**
 * So'm <-> dollar on student payments (Davrbek, 2026-11-30).
 *
 * A payment account owes in ONE currency. A transfer can arrive in the other
 * one; the person entering it gives the exchange rate of that moment
 * (so'm for 1 USD) and the transfer is credited to the account converted.
 * Same rounding as the database (convert_payment_currency): dollars to the
 * cent, so'm to the whole so'm.
 */

export type PaymentCurrency = 'UZS' | 'USD';

export const PAYMENT_CURRENCIES: PaymentCurrency[] = ['UZS', 'USD'];

export function normalizeCurrency(c: string | null | undefined): PaymentCurrency {
  return (c ?? '').toUpperCase() === 'USD' ? 'USD' : 'UZS';
}

/** Whether moving money between these two currencies needs an exchange rate. */
export function needsRate(from: string | null | undefined, to: string | null | undefined): boolean {
  return normalizeCurrency(from) !== normalizeCurrency(to);
}

/** A usable rate: a positive number. */
export function validRate(rate: number | string | null | undefined): number | null {
  const n = Number(rate);
  return Number.isFinite(n) && n > 0 ? n : null;
}

/**
 * Convert `amount` from one currency to the other. `rate` = so'm for 1 USD.
 * Returns null when a rate is needed and missing.
 */
export function convertAmount(
  amount: number,
  from: string | null | undefined,
  to: string | null | undefined,
  rate: number | string | null | undefined,
): number | null {
  const f = normalizeCurrency(from);
  const t = normalizeCurrency(to);
  if (f === t) return amount;
  const r = validRate(rate);
  if (r === null) return null;
  if (f === 'UZS' && t === 'USD') return Math.round((amount / r) * 100) / 100;
  return Math.round(amount * r);
}

/** Exact money text: "3 000 000 so'm", "$1,250.50". No millions rounding. */
export function formatMoney(amount: number, currency: string | null | undefined): string {
  const c = normalizeCurrency(currency);
  if (c === 'USD') {
    return `$${amount.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 })}`;
  }
  return `${Math.round(amount).toLocaleString('en-US').replace(/,/g, ' ')} so'm`;
}

/** Short symbol for an input adornment. */
export function currencySymbol(currency: string | null | undefined): string {
  return normalizeCurrency(currency) === 'USD' ? '$' : "so'm";
}

export interface ReceivedTransfer {
  amount: number | string;
  currency?: string | null;
  original_amount?: number | string | null;
  exchange_rate?: number | string | null;
}

/**
 * What a transfer really was, when it differs from what the account was
 * credited: e.g. 3,000,000 so'm received → $236.22 on a dollar account.
 * Null when the transfer was in the account's own currency.
 */
export function receivedDifferently(
  tx: ReceivedTransfer,
  accountCurrency: string | null | undefined,
): { amount: number; currency: PaymentCurrency; rate: number | null } | null {
  if (!tx.currency || tx.original_amount == null) return null;
  if (!needsRate(tx.currency, accountCurrency)) return null;
  return {
    amount: Number(tx.original_amount),
    currency: normalizeCurrency(tx.currency),
    rate: validRate(tx.exchange_rate),
  };
}
