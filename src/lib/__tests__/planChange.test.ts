import { describe, expect, it } from 'vitest';
import { buildPlanAccounts, previewPlanChange } from '../planChange';

describe('planChange', () => {
  it('builds the accounts of each tariff', () => {
    const premium = buildPlanAccounts('premium', 'installment');
    expect(premium.map((a) => [a.payment_type, a.amount, a.currency])).toEqual([
      ['initial_deposit', 3_000_000, 'UZS'],
      ['remaining_payment', 10_000_000, 'UZS'],
    ]);
    // NO RISK is one payment whatever the mode says.
    expect(buildPlanAccounts('no_risk', 'installment').map((a) => [a.payment_type, a.amount, a.currency])).toEqual([
      ['initial_deposit', 5000, 'USD'],
    ]);
    expect(buildPlanAccounts('free', 'one_time')).toEqual([]);
  });

  it('applies the season discount to the new accounts', () => {
    const [a] = buildPlanAccounts('no_risk', 'one_time', { seasonDiscountPercent: 10 });
    expect(a.amount).toBe(4500);
    expect(a.list_amount).toBe(5000);
  });

  it("moves a PREMIUM 3M so'm deposit onto NO RISK at the given rate", () => {
    const accounts = buildPlanAccounts('no_risk', 'one_time');
    const transfers = [{ id: 't1', amount: 3_000_000, accountCurrency: 'UZS', paid_on: '2026-11-20' }];
    const missing = previewPlanChange(accounts, transfers, '');
    expect(missing.needsRate).toBe(true);
    expect(missing.missingRate).toBe(true);
    const done = previewPlanChange(accounts, transfers, 12_700);
    expect(done.missingRate).toBe(false);
    expect(done.accounts[0].paid).toBe(236.22);
  });

  it('never converts a transfer twice when it goes back to its own currency', () => {
    const accounts = buildPlanAccounts('premium', 'installment');
    const transfers = [
      { id: 't1', amount: 236.22, accountCurrency: 'USD', currency: 'UZS', original_amount: 3_000_000, exchange_rate: 12_700, paid_on: '2026-11-20' },
    ];
    const p = previewPlanChange(accounts, transfers, null);
    expect(p.needsRate).toBe(false);
    expect(p.accounts[0].paid).toBe(3_000_000);
  });

  it('fills the first account first, then the second', () => {
    const accounts = buildPlanAccounts('premium', 'installment');
    const transfers = [
      { id: 'a', amount: 3_000_000, accountCurrency: 'UZS', paid_on: '2026-10-01' },
      { id: 'b', amount: 4_000_000, accountCurrency: 'UZS', paid_on: '2026-11-01' },
    ];
    const p = previewPlanChange(accounts, transfers, null);
    expect(p.accounts.map((a) => a.paid)).toEqual([3_000_000, 4_000_000]);
  });
});
