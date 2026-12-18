import { useState, useEffect } from 'react';
import { useTranslation } from 'react-i18next';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Textarea } from '@/components/ui/textarea';
import { Badge } from '@/components/ui/badge';
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select';
import { useToast } from '@/hooks/use-toast';
import { supabase } from '@/integrations/supabase/client';
import { useAuth } from '@/contexts/AuthContext';
import { useActiveIntake } from '@/contexts/IntakeContext';
import { CreditCard, Info } from 'lucide-react';
import { getPlanByValue, calculateDueDate } from '@/hooks/useStudentPlan';
import { calculateGatewayFee, getGatewayFeeRate, PAYMENT_METHODS_WITH_FEES } from '@/lib/paymentUtils';
import { MultiReceiptUpload } from '@/components/payments/MultiReceiptUpload';
import { DateField } from '@/components/ui/date-field';
import { AddInstallmentDialog, type InstallmentTarget } from '@/components/crm/payments/AddInstallmentDialog';
import { applyDiscount, discountError } from '@/lib/paymentDiscount';
import { recordInstallment } from '@/lib/recordInstallment';
import {
  convertAmount,
  currencySymbol,
  formatMoney,
  needsRate,
  normalizeCurrency,
  validRate,
} from '@/lib/paymentCurrency';
import { ReceivedCurrencyFields } from '@/components/crm/payments/ReceivedCurrencyFields';

interface AddPaymentDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  studentId: string;
  studentPlan?: string | null;
  studentPaymentMode?: string | null;
  contractDate?: string | null;
  existingPayments?: ExistingPayment[];
  onSuccess: () => void;
}

export interface ExistingPayment {
  id?: string;
  payment_type: string;
  status: string;
  amount?: number;
  paid_amount?: number;
  currency?: string;
}

const PAYMENT_TYPES = [
  { value: 'initial_deposit', label: 'Initial Deposit (1st Payment)' },
  { value: 'remaining_payment', label: 'Remaining Payment (2nd Payment)' },
  { value: 'other', label: 'Other' },
];

const CURRENCIES = [
  { value: 'UZS', label: "UZS (so'm)" },
  { value: 'USD', label: 'USD ($)' },
];

const todayIso = () => new Date().toISOString().split('T')[0];

/** "so'm" / "$" in front of a money input instead of a $ icon on every field. */
function MoneyAdornment({ currency }: { currency: string }) {
  return (
    <span className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-xs font-medium text-muted-foreground">
      {currencySymbol(currency)}
    </span>
  );
}

export function AddPaymentDialog({ 
  open, 
  onOpenChange, 
  studentId, 
  studentPlan: planValue,
  studentPaymentMode = 'one_time',
  contractDate,
  existingPayments = [],
  onSuccess 
}: AddPaymentDialogProps) {
  const { t } = useTranslation();
  const { toast } = useToast();
  const { user } = useAuth();
  const { activeIntakeId } = useActiveIntake();
  const [loading, setLoading] = useState(false);
  // Account a new transfer is being added to (opened from the notice below).
  const [installmentTarget, setInstallmentTarget] = useState<InstallmentTarget | null>(null);
  const [fetchedPlan, setFetchedPlan] = useState<string | null>(null);

  // Fallback: fetch plan from database if prop not provided
  useEffect(() => {
    if (!planValue && studentId && open) {
      supabase
        .from('profiles')
        .select('payment_plan, payment_mode')
        .eq('user_id', studentId)
        .single()
        .then(({ data }) => {
          if (data?.payment_plan) {
            setFetchedPlan(data.payment_plan);
          }
        });
    }
  }, [planValue, studentId, open]);

  // The season discount for this student, if there is one. It lives on
  // student_intakes and never reached the payment: the operator typed the list
  // price, the discount stayed on the student card, and the row looked
  // half-paid forever -- which also meant `isFullyCompleted` never fired, so
  // budgets, bonuses and income distribution were silently skipped for every
  // discounted student. Fetch it so the insert can record both numbers.
  const [discountPercent, setDiscountPercent] = useState(0);
  useEffect(() => {
    if (!studentId || !activeIntakeId || !open) {
      setDiscountPercent(0);
      return;
    }
    supabase
      .from('student_intakes')
      .select('discount_percent')
      .eq('student_id', studentId)
      .eq('intake_id', activeIntakeId)
      .maybeSingle()
      .then(({ data }) => setDiscountPercent(Number(data?.discount_percent) || 0));
  }, [studentId, activeIntakeId, open]);

  // Use fetched plan as fallback
  const effectivePlan = planValue || fetchedPlan;
  
  const planInfo = getPlanByValue(effectivePlan || '');
  const isInstallment = studentPaymentMode === 'installment';
  
  // Check which payments already exist
  const live = existingPayments.filter(p => p.status !== 'refunded');
  const hasInitialDeposit = live.some(p => p.payment_type === 'initial_deposit');
  const hasRemainingPayment = live.some(p => p.payment_type === 'remaining_payment');
  const isOpen = (p: ExistingPayment) =>
    p.amount !== undefined && Number(p.paid_amount ?? 0) < Number(p.amount);

  // Determine default payment type based on existing payments. An account that
  // is still being paid off comes first: the next transfer belongs on it, not
  // on a new "other" account (that is how split payments became new debts).
  const getDefaultPaymentType = () => {
    const openInitial = live.find(p => p.payment_type === 'initial_deposit' && isOpen(p));
    if (openInitial) return 'initial_deposit';
    if (!hasInitialDeposit) return 'initial_deposit';
    const openRemaining = live.find(p => p.payment_type === 'remaining_payment' && isOpen(p));
    if (openRemaining) return 'remaining_payment';
    if (isInstallment && !hasRemainingPayment) return 'remaining_payment';
    return 'other';
  };

  // Calculate initial expected amount based on plan
  const getInitialAmount = () => {
    if (!planInfo) return '';
    const paymentType = getDefaultPaymentType();
    if (isInstallment) {
      if (paymentType === 'initial_deposit') return planInfo.firstPayment.toString();
      if (paymentType === 'remaining_payment') return planInfo.secondPayment.toString();
      return '';
    }
    return planInfo.priceOneTime.toString();
  };

  const [formData, setFormData] = useState({
    paymentType: getDefaultPaymentType(),
    amount: getInitialAmount(),
    paidAmount: '',
    discount: '',
    currency: planInfo?.currency || 'UZS',
    paymentMethod: 'cash',
    gatewayFee: '',
    dueDate: '',
    notes: '',
    receiptUrls: [] as string[],
    // What the money paid now came in, the rate of this moment when it is not
    // the bill's currency, and the date on the receipt.
    paidCurrency: planInfo?.currency || 'UZS',
    rate: '',
    paidOn: todayIso(),
    // Rate used only to restate the tariff price in the other currency.
    priceRate: '',
  });
  // Whether the operator typed the received currency themselves; otherwise it
  // follows the bill's currency.
  const [paidCurrencyTouched, setPaidCurrencyTouched] = useState(false);

  // Auto-calculate gateway fee when paid amount or payment method changes
  useEffect(() => {
    const paidAmount = Number(formData.paidAmount) || 0;
    if (paidAmount > 0) {
      const calculatedFee = calculateGatewayFee(paidAmount, formData.paymentMethod);
      setFormData(prev => ({
        ...prev,
        gatewayFee: calculatedFee.toString(),
      }));
    }
  }, [formData.paidAmount, formData.paymentMethod]);

  // Auto-populate amount and due date based on student's plan and payment type
  useEffect(() => {
    if (!open) return;
    
    const paymentType = formData.paymentType as 'initial_deposit' | 'remaining_payment' | 'other';
    
    let amount = 0;
    if (planInfo) {
      if (isInstallment) {
        if (paymentType === 'initial_deposit') {
          amount = planInfo.firstPayment;
        } else if (paymentType === 'remaining_payment') {
          amount = planInfo.secondPayment;
        }
      } else {
        // For one-time, initial deposit is full amount
        if (paymentType === 'initial_deposit') {
          amount = planInfo.priceOneTime;
        }
      }
    }
    
    // Calculate due date based on contract date (7 working days)
    const dueDate = calculateDueDate(contractDate || null, paymentType, studentPaymentMode);
    
    setFormData(prev => ({
      ...prev,
      amount: amount > 0 ? amount.toString() : prev.amount,
      currency: planInfo?.currency || prev.currency,
      paidCurrency: paidCurrencyTouched ? prev.paidCurrency : planInfo?.currency || prev.currency,
      dueDate,
    }));
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [planInfo, studentPaymentMode, open, formData.paymentType, contractDate, isInstallment]);

  // The bill's currency changed: unless the operator picked otherwise, the
  // money is expected in the same currency.
  const handleCurrencyChange = (value: string) => {
    setFormData((prev) => {
      const next = { ...prev, currency: value, paidCurrency: paidCurrencyTouched ? prev.paidCurrency : value };
      // The tariff price is in the plan's currency. Typed into a so'm bill it
      // read "5 000 so'm" (= 0.0M UZS). Clear it so the price is entered in
      // the bill's currency, or restated with the rate below.
      if (planInfo && Number(prev.amount) > 0 && needsRate(planInfo.currency, value)) {
        const planPrices = [planInfo.priceOneTime, planInfo.firstPayment, planInfo.secondPayment];
        if (planPrices.includes(Number(prev.amount))) next.amount = '';
      }
      return next;
    });
  };

  // Re-apply the correct default payment type when the dialog opens or once the
  // existing payments finish loading. The initial useState value is computed on mount,
  // when `existingPayments` may still be empty, which previously left the type stuck on
  // 'initial_deposit' even though one already existed.
  useEffect(() => {
    if (open) {
      setFormData(prev => ({ ...prev, paymentType: getDefaultPaymentType() }));
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, hasInitialDeposit, hasRemainingPayment]);

  // Update amount when payment type changes
  const handlePaymentTypeChange = (value: string) => {
    setFormData(prev => ({ ...prev, paymentType: value }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();

    if (existingForType) return;

    if (!formData.amount || Number(formData.amount) <= 0) {
      toast({
        title: t('common.error'),
        description: t('crmMsg.invalidAmount', { defaultValue: 'Please enter a valid amount' }),
        variant: 'destructive',
      });
      return;
    }

    if (discountError(Number(formData.amount), Number(formData.discount))) {
      toast({ title: t('common.error'), description: t('payments.discount.tooBig'), variant: 'destructive' });
      return;
    }

    const paidNow = Number(formData.paidAmount) || 0;
    const mixed = paidNow > 0 && needsRate(formData.paidCurrency, formData.currency);
    if (mixed && !validRate(formData.rate)) {
      toast({
        title: t('common.error'),
        description: t('payments.currency.rateRequired', { defaultValue: "Kursni kiriting: 1 USD necha so'm" }),
        variant: 'destructive',
      });
      return;
    }

    setLoading(true);

    try {
      // The field holds the list price. A discount — typed as a sum, or else the
      // season percent — lowers what the student owes, and both numbers are
      // kept: list_amount feeds the P&L discount line, amount is what is due.
      const priced = applyDiscount(Number(formData.amount), Number(formData.discount), discountPercent);
      const amount = priced.amount;

      // 1. Open the bill with nothing paid yet. The money goes on in step 2 as
      //    a transfer (bo'lak), the same way every later transfer does — so a
      //    payment in the other currency is converted at the rate given now,
      //    and the bill's paid amount always equals its transfers.
      // NOTE: a DB trigger (payments_idempotent_initial_deposit) silently swallows
      // a duplicate `initial_deposit` insert (it updates the existing row and
      // RETURNs NULL), so the INSERT can legitimately return 0 rows.
      const { data: insertedPayment, error: paymentError } = await supabase
        .from('payments')
        .insert({
          student_id: studentId,
          payment_type: formData.paymentType,
          amount,
          list_amount: priced.listAmount,
          paid_amount: 0,
          currency: normalizeCurrency(formData.currency),
          status: 'pending',
          due_date: formData.dueDate || null,
          notes: formData.notes || null,
          intake_id: activeIntakeId,
        })
        .select()
        .maybeSingle();

      if (paymentError) throw paymentError;

      let payment = insertedPayment;

      if (!payment) {
        let query = supabase
          .from('payments')
          .select()
          .eq('student_id', studentId)
          .eq('payment_type', formData.paymentType)
          .neq('status', 'refunded');
        if (activeIntakeId) query = query.eq('intake_id', activeIntakeId);
        const { data: existingPayment, error: existingError } = await query
          .order('created_at', { ascending: false })
          .limit(1)
          .maybeSingle();

        if (existingError) throw existingError;
        payment = existingPayment;
      }

      if (!payment) {
        throw new Error('Could not create or locate the payment record');
      }

      // 2. The money paid now, as the first transfer. recordInstallment also
      //    books the gateway fee and, when this pays the bill in full, runs the
      //    fund / budget / bonus / income follow-ups exactly once.
      if (paidNow > 0) {
        await recordInstallment({
          paymentId: payment.id,
          studentId,
          amount: paidNow,
          paidOn: formData.paidOn || todayIso(),
          method: formData.paymentMethod,
          gatewayFee: Number(formData.gatewayFee) || 0,
          currency: normalizeCurrency(formData.paidCurrency),
          exchangeRate: mixed ? validRate(formData.rate) : null,
          notes: formData.notes,
          receiptUrls: formData.receiptUrls,
          plan: effectivePlan,
          intakeId: activeIntakeId,
        });
      }

      toast({
        title: t('common.success'),
        description: t('crmMsg.paymentRecorded', { defaultValue: 'Payment recorded successfully' }),
      });

      // Reset form
      setFormData({
        paymentType: 'initial_deposit',
        amount: '',
        paidAmount: '',
        discount: '',
        currency: 'UZS',
        paymentMethod: 'cash',
        gatewayFee: '',
        dueDate: '',
        notes: '',
        receiptUrls: [],
        paidCurrency: planInfo?.currency || 'UZS',
        rate: '',
        paidOn: todayIso(),
        priceRate: '',
      });
      setPaidCurrencyTouched(false);
      onOpenChange(false);
      onSuccess();
    } catch (error: unknown) {
      toast({
        title: t('common.error'),
        description: (error as { message?: string })?.message || 'Failed to record payment',
        variant: 'destructive',
      });
    } finally {
      setLoading(false);
    }
  };

  const netIncome = (Number(formData.paidAmount) || 0) - (Number(formData.gatewayFee) || 0);
  const priceInOtherCurrency = !!planInfo && needsRate(planInfo.currency, formData.currency);

  // Get expected amounts for display
  const getExpectedAmounts = () => {
    if (!planInfo) return null;
    
    if (isInstallment) {
      return {
        total: planInfo.priceInstallment,
        firstPayment: planInfo.firstPayment,
        secondPayment: planInfo.secondPayment,
        label: `${formatMoney(planInfo.firstPayment, planInfo.currency)} + ${formatMoney(planInfo.secondPayment, planInfo.currency)} = ${formatMoney(planInfo.priceInstallment, planInfo.currency)}`,
      };
    }
    
    return {
      total: planInfo.priceOneTime,
      firstPayment: planInfo.priceOneTime,
      secondPayment: 0,
      label: formatMoney(planInfo.priceOneTime, planInfo.currency),
    };
  };

  const expectedAmounts = getExpectedAmounts();

  // The chosen type already has an account: the money goes onto it as a
  // transfer. Opening a second account would record a second debt.
  const existingForType =
    formData.paymentType !== 'other'
      ? live.find(p => p.payment_type === formData.paymentType && p.id)
      : undefined;

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="sm:max-w-[500px] max-h-[90vh] flex flex-col">
        <DialogHeader className="flex-shrink-0">
          <DialogTitle className="flex items-center gap-2">
            <CreditCard className="h-5 w-5" />
            Add Payment
          </DialogTitle>
        </DialogHeader>
        
        <div className="flex-1 overflow-y-auto pr-2 space-y-4">

        {/* Plan Info Banner */}
        {planInfo && (
          <div className="bg-muted rounded-lg p-3 space-y-2">
            <div className="flex items-center gap-2">
              <Info className="h-4 w-4 text-primary" />
              <span className="text-sm font-medium">Student Plan: {planInfo.label}</span>
            </div>
            <div className="flex flex-wrap gap-2">
              <Badge variant="outline">{isInstallment ? '2 Installments' : 'One-time'}</Badge>
              {expectedAmounts && (
                <Badge variant="secondary">{expectedAmounts.label}</Badge>
              )}
            </div>
            {contractDate && (
              <p className="text-xs text-muted-foreground">
                Contract Date: {new Date(contractDate).toLocaleDateString()}
              </p>
            )}
          </div>
        )}

        {/* Payment Progress for Installments */}
        {isInstallment && (
          <div className="flex gap-2">
            <div className={`flex-1 p-2 rounded-lg border ${hasInitialDeposit ? 'bg-success/10 border-success' : 'bg-muted'}`}>
              <p className="text-xs font-medium">1st Payment</p>
              <p className={`text-xs ${hasInitialDeposit ? 'text-success' : 'text-muted-foreground'}`}>
                {hasInitialDeposit ? '✓ Recorded' : 'Pending'}
              </p>
            </div>
            <div className={`flex-1 p-2 rounded-lg border ${hasRemainingPayment ? 'bg-success/10 border-success' : 'bg-muted'}`}>
              <p className="text-xs font-medium">2nd Payment</p>
              <p className={`text-xs ${hasRemainingPayment ? 'text-success' : 'text-muted-foreground'}`}>
                {hasRemainingPayment ? '✓ Recorded' : 'Pending'}
              </p>
            </div>
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <Label>Payment Type</Label>
              <Select
                value={formData.paymentType}
                onValueChange={handlePaymentTypeChange}
              >
                <SelectTrigger>
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  {PAYMENT_TYPES.map((type) => (
                    <SelectItem key={type.value} value={type.value}>
                      {type.label}
                      {type.value === 'initial_deposit' && hasInitialDeposit && ` (${t('payments.installment.hasAccount')})`}
                      {type.value === 'remaining_payment' && hasRemainingPayment && ` (${t('payments.installment.hasAccount')})`}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
            </div>

            <div className="space-y-2">
              <Label>{t('payments.currency.bill', { defaultValue: 'Qarz valyutasi' })}</Label>
              <Select value={formData.currency} onValueChange={handleCurrencyChange}>
                <SelectTrigger>
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  {CURRENCIES.map((c) => (
                    <SelectItem key={c.value} value={c.value}>
                      {c.label}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
            </div>
          </div>

          {existingForType ? (
            <div className="space-y-3 rounded-lg border border-primary/30 bg-primary/5 p-3">
              <p className="text-sm font-medium">{t('payments.installment.accountExists')}</p>
              <p className="text-xs text-muted-foreground">
                {t('payments.currency.anyCurrencyHint', {
                  defaultValue: "Pul so'mda ham, dollarda ham kelishi mumkin — bo'lak qo'shayotganda valyuta va kursni tanlaysiz.",
                })}
              </p>
              {existingForType.amount !== undefined && existingForType.currency && (
                <p className="text-sm text-muted-foreground">
                  {t('payments.balanceLine', {
                    total: formatMoney(Number(existingForType.amount), existingForType.currency),
                    paid: formatMoney(Number(existingForType.paid_amount ?? 0), existingForType.currency),
                    left: formatMoney(
                      Math.max(Number(existingForType.amount) - Number(existingForType.paid_amount ?? 0), 0),
                      existingForType.currency,
                    ),
                  })}
                </p>
              )}
              <Button
                type="button"
                onClick={() =>
                  setInstallmentTarget({
                    id: existingForType.id as string,
                    student_id: studentId,
                    amount: Number(existingForType.amount ?? 0),
                    paid_amount: Number(existingForType.paid_amount ?? 0),
                    currency: existingForType.currency || formData.currency,
                  })
                }
                disabled={
                  existingForType.amount === undefined ||
                  Number(existingForType.paid_amount ?? 0) >= Number(existingForType.amount)
                }
              >
                {t('payments.installment.add')}
              </Button>
            </div>
          ) : (
          <>
          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <Label htmlFor="amount">
                {t('payments.discount.listPrice')} *
              </Label>
              <div className="relative">
                <MoneyAdornment currency={formData.currency} />
                <Input
                  id="amount"
                  type="number"
                  value={formData.amount}
                  onChange={(e) => setFormData({ ...formData, amount: e.target.value })}
                  placeholder={normalizeCurrency(formData.currency) === 'USD' ? '5000' : '5000000'}
                  className="pl-12"
                  required
                />
              </div>
              {formData.amount && Number(formData.amount) > 0 && (
                <p className="text-xs text-muted-foreground">= {formatMoney(Number(formData.amount), formData.currency)}</p>
              )}
            </div>

            <div className="space-y-2">
              <Label htmlFor="discount">{t('payments.discount.label')}</Label>
              <div className="relative">
                <MoneyAdornment currency={formData.currency} />
                <Input
                  id="discount"
                  type="number"
                  min={0}
                  value={formData.discount}
                  onChange={(e) => setFormData({ ...formData, discount: e.target.value })}
                  placeholder={
                    discountPercent > 0
                      ? t('payments.discount.seasonPlaceholder', { percent: discountPercent })
                      : t('payments.discount.placeholder')
                  }
                  className="pl-12"
                />
              </div>
              {(() => {
                const list = Number(formData.amount);
                if (!(list > 0)) return null;
                if (discountError(list, Number(formData.discount))) {
                  return <p className="text-xs font-medium text-destructive">{t('payments.discount.tooBig')}</p>;
                }
                const priced = applyDiscount(list, Number(formData.discount), discountPercent);
                if (priced.discount === 0) return null;
                return (
                  <p className="text-xs font-medium text-amber-600 dark:text-amber-500">
                    {t('payments.discount.due', {
                      discount: formatMoney(priced.discount, formData.currency),
                      due: formatMoney(priced.amount, formData.currency),
                    })}
                  </p>
                );
              })()}
            </div>

          </div>

          {priceInOtherCurrency && planInfo && (
            <div className="space-y-2 rounded-lg border border-amber-500/40 bg-amber-500/5 p-3">
              <p className="text-sm">
                {t('payments.currency.planPriceOther', {
                  defaultValue: "{{plan}} tarifi narxi {{price}}. Qarz {{bill}}da bo'lsa, narxni {{bill}}da yozing yoki kursni kiriting — o'zi hisoblaydi.",
                  plan: planInfo.label,
                  price: formatMoney(expectedAmounts?.firstPayment ?? planInfo.priceOneTime, planInfo.currency),
                  bill: normalizeCurrency(formData.currency),
                })}
              </p>
              <div className="flex items-end gap-2">
                <div className="flex-1 space-y-1">
                  <Label htmlFor="priceRate" className="text-xs">
                    {t('payments.currency.rate', { defaultValue: "Hozirgi kurs: 1 USD necha so'm?" })}
                  </Label>
                  <Input
                    id="priceRate"
                    type="number"
                    inputMode="decimal"
                    min="0"
                    step="any"
                    placeholder="12800"
                    value={formData.priceRate}
                    onChange={(e) => setFormData({ ...formData, priceRate: e.target.value })}
                  />
                </div>
                <Button
                  type="button"
                  variant="outline"
                  disabled={!validRate(formData.priceRate)}
                  onClick={() => {
                    const base = formData.paymentType === 'remaining_payment'
                      ? planInfo.secondPayment
                      : isInstallment ? planInfo.firstPayment : planInfo.priceOneTime;
                    const converted = convertAmount(base, planInfo.currency, formData.currency, formData.priceRate);
                    if (converted !== null) {
                      setFormData({
                        ...formData,
                        amount: String(converted),
                        // The same rate is most likely the one the money came in at.
                        rate: formData.rate || formData.priceRate,
                      });
                    }
                  }}
                >
                  {t('payments.currency.convertPrice', { defaultValue: 'Hisoblash' })}
                </Button>
              </div>
            </div>
          )}

          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <Label htmlFor="paidAmount">
                {t('payments.currency.paidNow', { defaultValue: "Hozir to'langan summa" })} ({normalizeCurrency(formData.paidCurrency)})
              </Label>
              <div className="relative">
                <MoneyAdornment currency={formData.paidCurrency} />
                <Input
                  id="paidAmount"
                  type="number"
                  value={formData.paidAmount}
                  onChange={(e) => setFormData({ ...formData, paidAmount: e.target.value })}
                  placeholder={t('payments.currency.paidNowPlaceholder', { defaultValue: "To'lagan bo'lsa yozing" })}
                  className="pl-12"
                />
              </div>
            </div>
            <div className="space-y-2">
              <Label htmlFor="paidOn">{t('payments.installment.paidOn')}</Label>
              <DateField id="paidOn" value={formData.paidOn} onChange={(v) => setFormData({ ...formData, paidOn: v })} />
            </div>
          </div>

          {Number(formData.paidAmount) > 0 && (
            <ReceivedCurrencyFields
              idPrefix="add-payment"
              accountCurrency={normalizeCurrency(formData.currency)}
              currency={normalizeCurrency(formData.paidCurrency)}
              onCurrencyChange={(c) => {
                setPaidCurrencyTouched(true);
                setFormData({ ...formData, paidCurrency: c });
              }}
              rate={formData.rate}
              onRateChange={(r) => setFormData({ ...formData, rate: r })}
              amount={Number(formData.paidAmount) || 0}
            />
          )}

          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <Label>Payment Method</Label>
              <Select
                value={formData.paymentMethod}
                onValueChange={(value) => setFormData({ ...formData, paymentMethod: value })}
              >
                <SelectTrigger>
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  {PAYMENT_METHODS_WITH_FEES.map((method) => (
                    <SelectItem key={method.value} value={method.value}>
                      {method.label} {method.feeRate > 0 && `(${(method.feeRate * 100).toFixed(1)}%)`}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
              <p className="text-xs text-muted-foreground">
                Fee: {getGatewayFeeRate(formData.paymentMethod)}
              </p>
            </div>

            <div className="space-y-2">
              <Label htmlFor="gatewayFee">Gateway Fee ({normalizeCurrency(formData.paidCurrency)})</Label>
              <div className="relative">
                <MoneyAdornment currency={formData.paidCurrency} />
                <Input
                  id="gatewayFee"
                  type="number"
                  value={formData.gatewayFee}
                  onChange={(e) => setFormData({ ...formData, gatewayFee: e.target.value })}
                  placeholder="0"
                  className="pl-12"
                />
              </div>
            </div>
          </div>

          <div className="space-y-2">
            <Label htmlFor="dueDate">Due Date</Label>
            <div className="relative">
              <DateField
                id="dueDate"
                value={formData.dueDate}
                onChange={(v) => setFormData({ ...formData, dueDate: v })}
                className="pl-9"
              />
            </div>
            {contractDate && (
              <p className="text-xs text-muted-foreground">
                Auto-calculated from contract date
              </p>
            )}
          </div>

          {/* Net Income Preview */}
          {formData.paidAmount && Number(formData.paidAmount) > 0 && (
            <div className="bg-success/20 rounded-lg p-3">
              <p className="text-sm text-muted-foreground">Net Income (You Will Receive):</p>
              <p className="text-xl font-bold text-success">
                {formatMoney(netIncome, formData.paidCurrency)}
              </p>
            </div>
          )}

          {/* Receipt Upload - Multiple Files */}
          <MultiReceiptUpload
            value={formData.receiptUrls}
            onChange={(urls) => setFormData({ ...formData, receiptUrls: urls })}
            studentId={studentId}
          />

          <div className="space-y-2">
            <Label htmlFor="notes">{t('common.notes')}</Label>
            <Textarea
              id="notes"
              value={formData.notes}
              onChange={(e) => setFormData({ ...formData, notes: e.target.value })}
              placeholder="Add notes about this payment..."
              rows={2}
            />
          </div>

          </>
          )}

          <div className="flex justify-end gap-3 pt-4">
            <Button type="button" variant="outline" onClick={() => onOpenChange(false)}>
              {t('common.cancel')}
            </Button>
            <Button type="submit" disabled={loading || !!existingForType}>
              {loading ? t('common.loading') : 'Record Payment'}
            </Button>
          </div>
        </form>
        </div>
      </DialogContent>
      <AddInstallmentDialog
        open={!!installmentTarget}
        onOpenChange={(o) => !o && setInstallmentTarget(null)}
        payment={installmentTarget}
        studentPlan={effectivePlan}
        onSuccess={() => {
          setInstallmentTarget(null);
          onOpenChange(false);
          onSuccess();
        }}
      />
    </Dialog>
  );
}
