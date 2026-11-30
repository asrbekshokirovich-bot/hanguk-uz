import { describe, expect, it } from 'vitest';
import { totalsByCurrency } from '../paymentBalance';

describe('totalsByCurrency', () => {
  it("keeps so'm and dollars apart and leaves refunds out of paid", () => {
    const rows = totalsByCurrency([
      { payment_type: 'initial_deposit', status: 'partial', amount: 5000, paid_amount: 500, currency: 'USD', transactions: [{ gateway_fee: 5 }] },
      { payment_type: 'other', status: 'completed', amount: 3_000_000, paid_amount: 3_000_000, currency: 'UZS', transactions: [{ gateway_fee: 30_000 }] },
      { payment_type: 'other', status: 'refunded', amount: 1_000_000, paid_amount: 1_000_000, currency: 'UZS' },
    ]);
    expect(rows).toEqual([
      { currency: 'UZS', paid: 3_000_000, fees: 30_000, net: 2_970_000, pending: 0, refunded: 1_000_000 },
      { currency: 'USD', paid: 500, fees: 5, net: 495, pending: 4500, refunded: 0 },
    ]);
  });
});
