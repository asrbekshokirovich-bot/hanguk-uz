import { calculateDueDate, getPlanByValue } from '@/hooks/useStudentPlan';
import { applyDiscount } from '@/lib/paymentDiscount';
import { convertAmount, needsRate, normalizeCurrency, validRate, type PaymentCurrency } from '@/lib/paymentCurrency';

/**
 * Changing a student's tariff (e.g. PREMIUM → NO RISK) with the money already
 * paid moved onto the new tariff's accounts (Davrbek, 2026-11-30: "3mln so'm
 * oldindan to'lov NO RISK'ning to'loviga o'tishi kerak").
 *
 * The database does the move (change_student_plan); this builds the new
 * accounts it is given and previews the result for the confirm dialog, using
 * the same rules: transfers oldest first, filling the first account first,
 * converted with the rate when the currency differs.
 */

/** Payment types that make up the contract price (moved on a tariff change). */
export const CONTRACT_PAYMENT_TYPES = ['initial_deposit', 'first_payment', 'full_payment', 'remaining_payment'];

export interface PlanAccount {
  payment_type: 'initial_deposit' | 'remaining_payment';
  amount: number;
  list_amount: number | null;
  currency: PaymentCurrency;
  due_date: string | null;
}

/** The contract accounts a tariff needs. FREE needs none. */
export function buildPlanAccounts(
  planValue: string,
  mode: string,
  opts: { seasonDiscountPercent?: number; contractDate?: string | null } = {},
): PlanAccount[] {
  const plan = getPlanByValue(planValue);
  if (!plan || plan.value === 'free') return [];
  const currency = normalizeCurrency(plan.currency);
  const installment = mode === 'installment' && plan.allowInstallment !== false && plan.secondPayment > 0;
  const pct = opts.seasonDiscountPercent ?? 0;
  const contract = opts.contractDate ?? null;

  const account = (type: PlanAccount['payment_type'], list: number): PlanAccount => {
    const priced = applyDiscount(list, 0, pct);
    return {
      payment_type: type,
      amount: priced.amount,
      list_amount: priced.listAmount,
      currency,
      due_date: type === 'initial_deposit' ? calculateDueDate(contract, 'initial_deposit', mode) || null : null,
    };
  };

  if (!installment) return [account('initial_deposit', plan.priceOneTime)];
  return [account('initial_deposit', plan.firstPayment), account('remaining_payment', plan.secondPayment)];
}

export interface PreviewTransfer {
  id: string;
  amount: number;
  /** Account currency the transfer sits on now. */
  accountCurrency: string;
  /** What was really received, when known. */
  currency?: string | null;
  original_amount?: number | null;
  exchange_rate?: number | null;
  paid_on?: string | null;
  created_at?: string;
}

export interface PreviewAccount extends PlanAccount {
  paid: number;
}

export interface PlanChangePreview {
  accounts: PreviewAccount[];
  /** Some paid money has to change currency, so a rate must be given. */
  needsRate: boolean;
  /** A rate is needed and none (or an invalid one) was given. */
  missingRate: boolean;
}

/** What the new accounts will look like after the move. */
export function previewPlanChange(
  accounts: PlanAccount[],
  transfers: PreviewTransfer[],
  rate: number | string | null | undefined,
): PlanChangePreview {
  const result: PreviewAccount[] = accounts.map((a) => ({ ...a, paid: 0 }));
  let rateNeeded = false;
  let missing = false;
  if (result.length === 0) return { accounts: result, needsRate: false, missingRate: false };

  const ordered = [...transfers].sort((a, b) =>
    `${a.paid_on ?? '9999'}${a.created_at ?? ''}`.localeCompare(`${b.paid_on ?? '9999'}${b.created_at ?? ''}`),
  );

  for (const tx of ordered) {
    let t = 0;
    while (t < result.length - 1 && result[t].paid >= result[t].amount) t += 1;
    const target = result[t];
    const srcCurrency = tx.currency && tx.original_amount != null ? tx.currency : tx.accountCurrency;
    const srcAmount = tx.currency && tx.original_amount != null ? Number(tx.original_amount) : Number(tx.amount);
    if (needsRate(srcCurrency, target.currency)) {
      rateNeeded = true;
      const converted = convertAmount(srcAmount, srcCurrency, target.currency, validRate(rate) ?? tx.exchange_rate);
      if (converted === null) {
        missing = true;
        continue;
      }
      target.paid += converted;
    } else {
      target.paid += srcAmount;
    }
  }

  return { accounts: result, needsRate: rateNeeded, missingRate: missing };
}
