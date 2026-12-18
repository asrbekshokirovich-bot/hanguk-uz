import { useEffect, useMemo, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { ArrowRight, Repeat } from 'lucide-react';
import { Dialog, DialogContent, DialogHeader, DialogTitle } from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import { useToast } from '@/hooks/use-toast';
import { supabase } from '@/integrations/supabase/client';
import { getPlanByValue, planAllowsInstallment } from '@/hooks/useStudentPlan';
import { formatMoney, validRate } from '@/lib/paymentCurrency';
import {
  CONTRACT_PAYMENT_TYPES,
  buildPlanAccounts,
  previewPlanChange,
  type PreviewTransfer,
} from '@/lib/planChange';
import { runPaidInFullFollowUps } from '@/lib/recordInstallment';

export interface PlanChangePayment {
  id: string;
  payment_type: string;
  status: string;
  amount: number;
  paid_amount: number;
  currency: string;
  paid_at?: string | null;
  transactions?: {
    id: string;
    amount: number;
    paid_on?: string | null;
    created_at: string;
    currency?: string | null;
    original_amount?: number | null;
    exchange_rate?: number | null;
  }[];
}

const TYPE_LABEL: Record<string, string> = {
  initial_deposit: "1-to'lov",
  first_payment: "1-to'lov",
  full_payment: "To'liq to'lov",
  remaining_payment: "2-to'lov (natijadan keyin)",
};

/**
 * Switch a student to another tariff and carry the money already paid over
 * (Davrbek, 2026-11-30): a PREMIUM student who paid the 3,000,000 so'm
 * deposit moves to NO RISK, and those 3,000,000 so'm count towards the NO
 * RISK payment — converted at the rate typed here. Unpaid PREMIUM bills
 * (the 10,000,000 after the result) stop being owed.
 */
export function ChangePlanDialog({
  open,
  onOpenChange,
  studentId,
  currentPlan,
  currentMode,
  targetPlan,
  targetMode,
  contractDate,
  payments,
  intakeId,
  onDone,
}: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  studentId: string;
  currentPlan: string | null;
  currentMode: string | null;
  targetPlan: string | null;
  /** Mode to start with (e.g. the one chosen in the edit form). */
  targetMode?: string | null;
  contractDate: string | null;
  payments: PlanChangePayment[];
  intakeId: string | null;
  onDone: () => void;
}) {
  const { t } = useTranslation();
  const { toast } = useToast();
  const [mode, setMode] = useState('one_time');
  const [rate, setRate] = useState('');
  const [saving, setSaving] = useState(false);
  const [seasonPct, setSeasonPct] = useState(0);

  const newPlan = targetPlan ? getPlanByValue(targetPlan) : undefined;
  const oldPlan = currentPlan ? getPlanByValue(currentPlan) : undefined;
  const installmentAllowed = planAllowsInstallment(targetPlan) && (newPlan?.secondPayment ?? 0) > 0;

  useEffect(() => {
    if (!open) return;
    setMode(installmentAllowed && (targetMode ?? currentMode) === 'installment' ? 'installment' : 'one_time');
    setRate('');
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, targetPlan]);

  // The season discount, if any, applies to the new tariff too.
  useEffect(() => {
    if (!open || !intakeId) {
      setSeasonPct(0);
      return;
    }
    supabase
      .from('student_intakes')
      .select('discount_percent')
      .eq('student_id', studentId)
      .eq('intake_id', intakeId)
      .maybeSingle()
      .then(({ data }) => setSeasonPct(Number(data?.discount_percent) || 0));
  }, [open, intakeId, studentId]);

  const oldAccounts = useMemo(
    () => payments.filter((p) => p.status !== 'refunded' && CONTRACT_PAYMENT_TYPES.includes(p.payment_type)),
    [payments],
  );

  const transfers: PreviewTransfer[] = useMemo(() => {
    const list: PreviewTransfer[] = [];
    for (const p of oldAccounts) {
      let onTransfers = 0;
      for (const tx of p.transactions ?? []) {
        onTransfers += Number(tx.amount) || 0;
        list.push({
          id: tx.id,
          amount: Number(tx.amount),
          accountCurrency: p.currency,
          currency: tx.currency,
          original_amount: tx.original_amount,
          exchange_rate: tx.exchange_rate,
          paid_on: tx.paid_on,
          created_at: tx.created_at,
        });
      }
      // Money recorded before transfers were kept moves too.
      const legacy = Number(p.paid_amount) - onTransfers;
      if (legacy > 0) {
        list.push({ id: `legacy-${p.id}`, amount: legacy, accountCurrency: p.currency, paid_on: p.paid_at?.slice(0, 10) ?? null });
      }
    }
    return list;
  }, [oldAccounts]);

  const accounts = useMemo(
    () => (targetPlan ? buildPlanAccounts(targetPlan, mode, { seasonDiscountPercent: seasonPct, contractDate }) : []),
    [targetPlan, mode, seasonPct, contractDate],
  );
  const preview = previewPlanChange(accounts, transfers, rate);
  const unpaidOld = oldAccounts.filter((p) => Number(p.paid_amount) < Number(p.amount));

  const save = async () => {
    if (!targetPlan) return;
    if (preview.missingRate) {
      toast({
        title: t('common.error'),
        description: t('payments.currency.rateRequired', { defaultValue: "Kursni kiriting: 1 USD necha so'm" }),
        variant: 'destructive',
      });
      return;
    }
    setSaving(true);
    try {
      const { data, error } = await supabase.rpc('change_student_plan', {
        p_student_id: studentId,
        p_plan: targetPlan,
        p_mode: mode,
        p_accounts: accounts as unknown as never,
        p_exchange_rate: validRate(rate) ?? undefined,
        p_intake_id: intakeId ?? undefined,
      });
      if (error) throw error;

      // An account the moved money now pays in full gets the usual follow-ups.
      for (const row of data ?? []) {
        if (row.is_completed && !row.was_completed) {
          await runPaidInFullFollowUps({
            paymentId: row.payment_id,
            studentId,
            paid: Number(row.paid_amount),
            plan: targetPlan,
            intakeId,
          });
        }
      }

      toast({
        title: t('common.success'),
        description: t('payments.planChange.done', {
          defaultValue: "Tarif {{plan}} ga o'zgardi, to'langan pul yangi tarifga o'tkazildi",
          plan: newPlan?.label ?? targetPlan,
        }),
      });
      onOpenChange(false);
      onDone();
    } catch (err: unknown) {
      const message = err instanceof Error ? err.message : (err as { message?: string })?.message ?? String(err);
      toast({ title: t('common.error'), description: message, variant: 'destructive' });
    } finally {
      setSaving(false);
    }
  };

  return (
    <Dialog open={open} onOpenChange={(o) => !saving && onOpenChange(o)}>
      <DialogContent className="flex max-h-[90vh] flex-col sm:max-w-[520px]">
        <DialogHeader>
          <DialogTitle className="flex items-center gap-2">
            <Repeat className="h-5 w-5" />
            {t('payments.planChange.title', { defaultValue: "Tarifni o'zgartirish" })}
          </DialogTitle>
        </DialogHeader>

        <div className="flex-1 space-y-4 overflow-y-auto pr-1">
          <div className="flex items-center gap-2 text-sm font-semibold">
            <span>{oldPlan?.label ?? currentPlan?.toUpperCase() ?? '—'}</span>
            <ArrowRight className="h-4 w-4 text-muted-foreground" />
            <span>{newPlan?.label ?? targetPlan?.toUpperCase()}</span>
          </div>

          {installmentAllowed && (
            <div className="space-y-2">
              <Label>{t('student.paymentMode', { defaultValue: "To'lov turi" })}</Label>
              <Select value={mode} onValueChange={setMode}>
                <SelectTrigger>
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="one_time">{t('payments.planChange.oneTime', { defaultValue: 'Bir martada' })}</SelectItem>
                  <SelectItem value="installment">{t('payments.planChange.twoPayments', { defaultValue: "2 bo'lib" })}</SelectItem>
                </SelectContent>
              </Select>
            </div>
          )}

          <div className="space-y-2">
            <p className="text-sm font-medium">{t('payments.planChange.now', { defaultValue: "Hozirgi to'lovlar" })}</p>
            {oldAccounts.length === 0 ? (
              <p className="text-sm text-muted-foreground">{t('payments.planChange.noneNow', { defaultValue: "To'lov hisobi yo'q" })}</p>
            ) : (
              <ul className="divide-y rounded-lg border text-sm">
                {oldAccounts.map((p) => (
                  <li key={p.id} className="flex flex-wrap justify-between gap-2 p-2">
                    <span>{TYPE_LABEL[p.payment_type] ?? p.payment_type}</span>
                    <span className="tabular-nums text-muted-foreground">
                      {t('payments.planChange.paidOf', {
                        defaultValue: '{{paid}} / {{total}} to\'langan',
                        paid: formatMoney(Number(p.paid_amount), p.currency),
                        total: formatMoney(Number(p.amount), p.currency),
                      })}
                    </span>
                  </li>
                ))}
              </ul>
            )}
          </div>

          {preview.needsRate && (
            <div className="space-y-2 rounded-lg border border-amber-500/40 bg-amber-500/5 p-3">
              <Label htmlFor="plan-change-rate">
                {t('payments.currency.rate', { defaultValue: "Hozirgi kurs: 1 USD necha so'm?" })} *
              </Label>
              <Input
                id="plan-change-rate"
                type="number"
                inputMode="decimal"
                min="0"
                step="any"
                placeholder="12800"
                value={rate}
                onChange={(e) => setRate(e.target.value)}
              />
              <p className="text-xs text-muted-foreground">
                {t('payments.planChange.rateWhy', {
                  defaultValue: "To'langan pul boshqa valyutada. Yangi tarif hisobiga shu kurs bilan o'tkaziladi.",
                })}
              </p>
            </div>
          )}

          <div className="space-y-2">
            <p className="text-sm font-medium">{t('payments.planChange.after', { defaultValue: "Yangi tarif bo'yicha" })}</p>
            {preview.accounts.length === 0 ? (
              <p className="text-sm text-muted-foreground">
                {t('payments.planChange.free', {
                  defaultValue: "Bu tarifda to'lov yo'q. Faqat tarif o'zgaradi, to'lovlar o'z joyida qoladi.",
                })}
              </p>
            ) : (
              <ul className="divide-y rounded-lg border text-sm">
                {preview.accounts.map((a) => (
                  <li key={a.payment_type} className="flex flex-wrap justify-between gap-2 p-2">
                    <span>{TYPE_LABEL[a.payment_type] ?? a.payment_type}</span>
                    <span className="tabular-nums">
                      {preview.missingRate
                        ? t('payments.planChange.needRate', { defaultValue: 'kurs kiriting' })
                        : t('payments.planChange.paidOf', {
                            defaultValue: "{{paid}} / {{total}} to'langan",
                            paid: formatMoney(a.paid, a.currency),
                            total: formatMoney(a.amount, a.currency),
                          })}
                    </span>
                  </li>
                ))}
              </ul>
            )}
          </div>

          {preview.accounts.length > 0 && unpaidOld.length > 0 && (
            <p className="text-xs text-muted-foreground">
              {t('payments.planChange.oldDebtsGone', {
                defaultValue: "Eski tarifning to'lanmagan qismi endi qarz bo'lib turmaydi. Bo'laklar va cheklar saqlanadi.",
              })}
            </p>
          )}
        </div>

        <div className="flex justify-end gap-3 pt-2">
          <Button variant="outline" onClick={() => onOpenChange(false)} disabled={saving}>
            {t('common.cancel')}
          </Button>
          <Button onClick={save} disabled={saving || !targetPlan || (preview.needsRate && preview.missingRate)}>
            {saving ? t('common.loading') : t('payments.planChange.confirm', { defaultValue: "Tarifni o'zgartirish" })}
          </Button>
        </div>
      </DialogContent>
    </Dialog>
  );
}
