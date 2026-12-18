import { supabase } from '@/integrations/supabase/client';
import { allocateOperationalFund } from '@/hooks/useOperationalFund';
import { distributeIncomeFromPayment } from '@/hooks/useIncomeDistribution';
import { allocateBudgetsForPayment } from '@/hooks/useStudentBudgets';
import { createBonusForPayment } from '@/hooks/useStaffBonuses';
import { getPaymentMethodLabel } from '@/lib/paymentUtils';
import { receiptPath } from '@/lib/receiptUrl';

export interface InstallmentInput {
  paymentId: string;
  studentId: string;
  amount: number;
  /** YYYY-MM-DD — the date on the receipt. */
  paidOn: string;
  method: string;
  /** Gateway fee in the currency the money was received in. */
  gatewayFee: number;
  /** Currency the money was actually received in (may differ from the account's). */
  currency: string;
  /** So'm for 1 USD — required when `currency` differs from the account's. */
  exchangeRate?: number | null;
  notes?: string;
  receiptUrls: string[];
  /** Student's tariff, for budgets and the staff bonus once fully paid. */
  plan?: string | null;
  intakeId?: string | null;
}

export interface InstallmentResult {
  transactionId: string;
  paidAmount: number;
  amount: number;
  completedNow: boolean;
  /** What was added to the account, in the account's currency. */
  credited: number;
}

/**
 * Record one transfer (bo'lak) against an existing payment account.
 *
 * The transfer and the account's paid amount move together in one database
 * call (record_payment_installment), so a half-written state cannot happen.
 * When this transfer is the one that pays the account in full, the same
 * follow-ups as a one-shot payment run: operational fund, budgets, staff bonus
 * and income distribution — exactly once, on the transition to paid.
 */
export async function recordInstallment(input: InstallmentInput): Promise<InstallmentResult> {
  const { data, error } = await supabase.rpc('record_payment_installment', {
    p_payment_id: input.paymentId,
    p_amount: input.amount,
    p_paid_on: input.paidOn,
    p_method: input.method,
    p_gateway_fee: input.gatewayFee,
    p_notes: input.notes || undefined,
    p_receipt_urls: input.receiptUrls,
    p_currency: input.currency,
    p_exchange_rate: input.exchangeRate ?? undefined,
  });
  if (error) throw error;
  const row = Array.isArray(data) ? data[0] : data;
  if (!row) throw new Error("Bo'lak saqlanmadi");

  // Gateway commission as an expense, in the currency it was actually charged.
  if (input.gatewayFee > 0) {
    const label = getPaymentMethodLabel(input.method);
    const { error: expenseError } = await supabase.from('expenses').insert({
      category: 'gateway_fee',
      description: `${label} to'lov komissiyasi`,
      amount: input.gatewayFee,
      currency: input.currency,
      payment_method: input.method,
      recipient: label,
      expense_date: input.paidOn,
      notes: `Auto-generated fee for transaction ${row.transaction_id}`,
      linked_transaction_id: row.transaction_id,
    });
    if (expenseError) console.error('Failed to create gateway fee expense:', expenseError);
  }

  const completedNow = !row.was_completed && row.is_completed;
  if (completedNow) {
    await runPaidInFullFollowUps({
      paymentId: input.paymentId,
      studentId: input.studentId,
      paid: Number(row.new_paid_amount),
      plan: input.plan,
      intakeId: input.intakeId,
    });
  }

  return {
    transactionId: row.transaction_id,
    paidAmount: Number(row.new_paid_amount),
    amount: Number(row.payment_amount),
    completedNow,
    credited: Number(row.credited_amount ?? input.amount),
  };
}

/**
 * What happens once an account is paid in full: operational fund, budgets,
 * staff bonus, income distribution. Each step skips itself if it already ran
 * for this payment, so calling it again is harmless.
 */
export async function runPaidInFullFollowUps(args: {
  paymentId: string;
  studentId: string;
  paid: number;
  plan?: string | null;
  intakeId?: string | null;
}): Promise<void> {
  await allocateOperationalFund(args.paymentId, args.studentId, args.paid);
  if (args.plan) {
    await allocateBudgetsForPayment(args.studentId, args.plan, args.paymentId, args.intakeId ?? null);
    await createBonusForPayment(args.studentId, args.plan);
  }
  await distributeIncomeFromPayment(args.paymentId, args.paid, args.studentId);
  window.dispatchEvent(new CustomEvent('operational-fund-updated'));
}

/** Attach more receipt images to a transfer that is already recorded. */
export async function addReceiptsToTransfer(
  transactionId: string,
  existing: string[],
  added: string[],
): Promise<string[]> {
  const urls = [...existing, ...added.filter((u) => !existing.includes(u))];
  const { error } = await supabase
    .from('payment_transactions')
    .update({ receipt_urls: urls, receipt_url: urls[0] ?? null })
    .eq('id', transactionId);
  if (error) throw error;
  return urls;
}

export interface DeletedInstallment {
  paymentId: string;
  removedAmount: number;
  newPaidAmount: number;
  /** Storage files that could not be removed (the transfer itself is gone). */
  receiptsLeft: string[];
}

/**
 * Delete one transfer (bo'lak) and lower the payment's paid amount by it —
 * delete_payment_installment() (owner, admin, payment_delete_access). Its
 * receipt files are then removed from storage; a file that cannot be removed
 * is reported, not fatal, since nothing points at it any more.
 */
export async function deleteInstallment(transactionId: string): Promise<DeletedInstallment> {
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const { data, error } = await (supabase.rpc as any)('delete_payment_installment', {
    p_transaction_id: transactionId,
  });
  if (error) throw error;
  const row = (Array.isArray(data) ? data[0] : data) as
    | { payment_id: string; removed_amount: number; new_paid_amount: number; receipt_urls: string[] | null }
    | undefined;
  if (!row) throw new Error("Bo'lak topilmadi");
  const paths = (row.receipt_urls ?? []).map((u) => receiptPath(u)).filter((p): p is string => !!p);
  let receiptsLeft: string[] = [];
  if (paths.length > 0) {
    const { data: removed, error: removeError } = await supabase.storage.from('payment-receipts').remove(paths);
    const gone = new Set((removed ?? []).map((o) => o.name));
    receiptsLeft = removeError ? paths : paths.filter((p) => !gone.has(p));
  }
  return {
    paymentId: row.payment_id,
    removedAmount: Number(row.removed_amount),
    newPaidAmount: Number(row.new_paid_amount),
    receiptsLeft,
  };
}
