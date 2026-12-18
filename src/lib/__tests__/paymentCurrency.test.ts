import { describe, expect, it } from 'vitest';
import { convertAmount, formatMoney, needsRate, receivedDifferently, validRate } from '../paymentCurrency';

describe('paymentCurrency', () => {
  it('converts so\'m to dollars to the cent and dollars to whole so\'m', () => {
    expect(convertAmount(3_000_000, 'UZS', 'USD', 12_700)).toBe(236.22);
    expect(convertAmount(100, 'USD', 'UZS', 12_800)).toBe(1_280_000);
    expect(convertAmount(5000, 'USD', 'USD', null)).toBe(5000);
  });

  it('needs a positive rate only when the currency changes', () => {
    expect(needsRate('UZS', 'usd')).toBe(true);
    expect(needsRate('USD', 'USD')).toBe(false);
    expect(convertAmount(100, 'USD', 'UZS', '')).toBeNull();
    expect(convertAmount(100, 'USD', 'UZS', -5)).toBeNull();
    expect(validRate('12 800')).toBeNull();
    expect(validRate('12800')).toBe(12800);
  });

  it('writes exact amounts', () => {
    expect(formatMoney(3_050_000, 'UZS')).toBe("3 050 000 so'm");
    expect(formatMoney(236.2, 'USD')).toBe('$236.2');
    expect(formatMoney(5000, 'USD')).toBe('$5,000');
  });

  it('tells when a transfer came in the other currency', () => {
    expect(receivedDifferently({ amount: 236.22, currency: 'UZS', original_amount: 3_000_000, exchange_rate: 12_700 }, 'USD'))
      .toEqual({ amount: 3_000_000, currency: 'UZS', rate: 12_700 });
    expect(receivedDifferently({ amount: 100, currency: 'USD', original_amount: 100 }, 'USD')).toBeNull();
    expect(receivedDifferently({ amount: 100 }, 'USD')).toBeNull();
  });
});
