import { useTranslation } from 'react-i18next';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import {
  PAYMENT_CURRENCIES,
  convertAmount,
  formatMoney,
  needsRate,
  validRate,
} from '@/lib/paymentCurrency';

/**
 * "Pul qaysi valyutada keldi?" + the exchange rate of this moment when it is
 * not the account's currency, with the amount the account will be credited.
 *
 * The rate is asked every time the currencies differ — never guessed or
 * remembered — because it is the rate at the moment the money came in.
 */
export function ReceivedCurrencyFields({
  idPrefix,
  accountCurrency,
  currency,
  onCurrencyChange,
  rate,
  onRateChange,
  amount,
}: {
  idPrefix: string;
  /** What the account owes in. */
  accountCurrency: string;
  /** What the money was received in. */
  currency: string;
  onCurrencyChange: (c: string) => void;
  rate: string;
  onRateChange: (r: string) => void;
  /** Received amount typed so far (for the "= X hisobga" line). */
  amount: number;
}) {
  const { t } = useTranslation();
  const mixed = needsRate(currency, accountCurrency);
  const credited = mixed && amount > 0 ? convertAmount(amount, currency, accountCurrency, rate) : null;

  return (
    <div className="space-y-3">
      <div className="space-y-2">
        <Label>{t('payments.currency.received', { defaultValue: 'Pul qaysi valyutada keldi?' })}</Label>
        <Select value={currency} onValueChange={onCurrencyChange}>
          <SelectTrigger id={`${idPrefix}-currency`}>
            <SelectValue />
          </SelectTrigger>
          <SelectContent>
            {PAYMENT_CURRENCIES.map((c) => (
              <SelectItem key={c} value={c}>
                {c === 'UZS' ? "UZS (so'm)" : 'USD ($)'}
              </SelectItem>
            ))}
          </SelectContent>
        </Select>
      </div>

      {mixed && (
        <div className="space-y-2 rounded-lg border border-amber-500/40 bg-amber-500/5 p-3">
          <Label htmlFor={`${idPrefix}-rate`}>
            {t('payments.currency.rate', { defaultValue: "Hozirgi kurs: 1 USD necha so'm?" })} *
          </Label>
          <Input
            id={`${idPrefix}-rate`}
            type="number"
            inputMode="decimal"
            min="0"
            step="any"
            placeholder="12800"
            value={rate}
            onChange={(e) => onRateChange(e.target.value)}
            required
          />
          <p className="text-xs text-muted-foreground">
            {t('payments.currency.rateWhy', {
              defaultValue: 'Hisob {{account}}da. Pul {{received}}da keldi, shuning uchun shu paytdagi kurs kerak.',
              account: accountCurrency,
              received: currency,
            })}
          </p>
          {credited !== null && validRate(rate) && (
            <p className="text-sm font-medium">
              {t('payments.currency.credited', {
                defaultValue: '{{received}} → hisobga {{credited}} yoziladi',
                received: formatMoney(amount, currency),
                credited: formatMoney(credited, accountCurrency),
              })}
            </p>
          )}
        </div>
      )}
    </div>
  );
}
