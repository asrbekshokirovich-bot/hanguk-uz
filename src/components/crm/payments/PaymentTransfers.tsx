import { useState } from 'react';
import { useTranslation } from 'react-i18next';
import { format } from 'date-fns';
import { ImagePlus, Plus, Receipt, Trash2 } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Dialog, DialogContent, DialogHeader, DialogTitle } from '@/components/ui/dialog';
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from '@/components/ui/alert-dialog';
import { useToast } from '@/hooks/use-toast';
import { MultiReceiptUpload } from '@/components/payments/MultiReceiptUpload';
import { getPaymentMethodLabel } from '@/lib/paymentUtils';
import { addReceiptsToTransfer, deleteInstallment } from '@/lib/recordInstallment';
import { receiptsOf } from '@/lib/paymentBalance';
import { formatMoney, receivedDifferently } from '@/lib/paymentCurrency';
import { SignedReceiptLink } from '@/components/payments/SignedReceipt';

export interface TransferRow {
  id: string;
  amount: number;
  payment_method: string | null;
  created_at: string;
  paid_on?: string | null;
  receipt_url?: string | null;
  receipt_urls?: string[] | null;
  /** What was really received when it was the other currency. */
  currency?: string | null;
  original_amount?: number | null;
  exchange_rate?: number | null;
}

/**
 * The transfers (bo'laklar) behind one payment account, oldest first, each
 * with its paid date, amount, method and receipt images — and the two things
 * staff need here: add another transfer, add a receipt to one already saved.
 */
export function PaymentTransfers({
  transfers,
  currency,
  studentId,
  canAdd,
  canDelete = false,
  onAddInstallment,
  onChanged,
}: {
  transfers: TransferRow[] | undefined;
  currency: string;
  studentId: string;
  canAdd: boolean;
  /** Owner, admin or payment_delete_access — useUserRole().canDeletePaymentInstallments. */
  canDelete?: boolean;
  onAddInstallment: () => void;
  onChanged: () => void;
}) {
  const { t } = useTranslation();
  const { toast } = useToast();
  const [receiptFor, setReceiptFor] = useState<TransferRow | null>(null);
  const [added, setAdded] = useState<string[]>([]);
  const [saving, setSaving] = useState(false);
  const [deleteFor, setDeleteFor] = useState<TransferRow | null>(null);
  const [deleting, setDeleting] = useState(false);

  const confirmDelete = async () => {
    if (!deleteFor) return;
    setDeleting(true);
    try {
      const res = await deleteInstallment(deleteFor.id);
      toast({
        title: t('common.success'),
        description: t('payments.installment.deleted', { amount: formatMoney(res.removedAmount, currency) }),
      });
      setDeleteFor(null);
      onChanged();
    } catch (error: unknown) {
      const message = error instanceof Error ? error.message : String(error);
      toast({ title: t('common.error'), description: message, variant: 'destructive' });
    } finally {
      setDeleting(false);
    }
  };

  const rows = [...(transfers ?? [])].sort((a, b) =>
    (a.paid_on ?? a.created_at).localeCompare(b.paid_on ?? b.created_at),
  );

  const saveReceipts = async () => {
    if (!receiptFor || added.length === 0) {
      setReceiptFor(null);
      return;
    }
    setSaving(true);
    try {
      await addReceiptsToTransfer(receiptFor.id, receiptsOf(receiptFor), added);
      toast({ title: t('common.success'), description: t('payments.installment.receiptsSaved') });
      setReceiptFor(null);
      setAdded([]);
      onChanged();
    } catch (error: unknown) {
      const message = error instanceof Error ? error.message : String(error);
      toast({ title: t('common.error'), description: message, variant: 'destructive' });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="space-y-2">
      <div className="flex items-center justify-between">
        <p className="text-sm font-medium">{t('payments.installment.listTitle', { count: rows.length })}</p>
        {canAdd && (
          <Button size="sm" variant="outline" className="gap-1" onClick={onAddInstallment}>
            <Plus className="h-4 w-4" />
            {t('payments.installment.add')}
          </Button>
        )}
      </div>

      {rows.length === 0 ? (
        <p className="text-sm text-muted-foreground">{t('payments.installment.none')}</p>
      ) : (
        <ul className="divide-y rounded-lg border">
          {rows.map((tx) => {
            const receipts = receiptsOf(tx);
            const date = tx.paid_on ?? tx.created_at;
            return (
              <li key={tx.id} className="flex flex-wrap items-center gap-x-3 gap-y-2 p-2 text-sm">
                <span className="tabular-nums text-muted-foreground">{format(new Date(date), 'dd.MM.yyyy')}</span>
                <span className="font-semibold tabular-nums">{formatMoney(Number(tx.amount), currency)}</span>
                {(() => {
                  const received = receivedDifferently(tx, currency);
                  if (!received) return null;
                  return (
                    <span className="text-xs text-muted-foreground tabular-nums">
                      {t('payments.currency.receivedAs', {
                        defaultValue: '({{amount}} keldi, kurs {{rate}})',
                        amount: formatMoney(received.amount, received.currency),
                        rate: received.rate ? received.rate.toLocaleString('en-US').replace(/,/g, ' ') : '—',
                      })}
                    </span>
                  );
                })()}
                {tx.payment_method && (
                  <span className="text-muted-foreground">{getPaymentMethodLabel(tx.payment_method)}</span>
                )}
                <div className="ml-auto flex flex-wrap items-center gap-1.5">
                  {receipts.map((url, i) => (
                    <SignedReceiptLink
                      key={url}
                      url={url}
                      title={t('payments.installment.receiptN', { n: i + 1 })}
                      className="block h-9 w-9 overflow-hidden rounded border bg-muted"
                    >
                      {(href) => href && <img src={href} alt="" className="h-full w-full object-cover" loading="lazy" />}
                    </SignedReceiptLink>
                  ))}
                  {receipts.length === 0 && (
                    <span className="flex items-center gap-1 text-xs text-muted-foreground">
                      <Receipt className="h-3.5 w-3.5" />
                      {t('payments.installment.noReceipt')}
                    </span>
                  )}
                  <Button
                    type="button"
                    size="icon"
                    variant="ghost"
                    className="h-8 w-8"
                    title={t('payments.installment.addReceipt')}
                    aria-label={t('payments.installment.addReceipt')}
                    onClick={() => {
                      setAdded([]);
                      setReceiptFor(tx);
                    }}
                  >
                    <ImagePlus className="h-4 w-4" />
                  </Button>
                  {canDelete && (
                    <Button
                      type="button"
                      size="icon"
                      variant="ghost"
                      className="h-8 w-8 text-destructive hover:text-destructive"
                      title={t('payments.installment.delete')}
                      aria-label={t('payments.installment.delete')}
                      onClick={() => setDeleteFor(tx)}
                    >
                      <Trash2 className="h-4 w-4" />
                    </Button>
                  )}
                </div>
              </li>
            );
          })}
        </ul>
      )}

      <AlertDialog open={!!deleteFor} onOpenChange={(o) => !o && !deleting && setDeleteFor(null)}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>{t('payments.installment.deleteTitle')}</AlertDialogTitle>
            <AlertDialogDescription>
              {deleteFor &&
                t('payments.installment.deleteBody', {
                  amount: formatMoney(Number(deleteFor.amount), currency),
                  date: format(new Date(deleteFor.paid_on ?? deleteFor.created_at), 'dd.MM.yyyy'),
                })}
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel disabled={deleting}>{t('common.cancel')}</AlertDialogCancel>
            <AlertDialogAction
              className="bg-destructive text-destructive-foreground hover:bg-destructive/90"
              disabled={deleting}
              onClick={(e) => {
                e.preventDefault();
                void confirmDelete();
              }}
            >
              {deleting ? t('common.loading') : t('payments.installment.deleteConfirm')}
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>

      <Dialog open={!!receiptFor} onOpenChange={(o) => !o && setReceiptFor(null)}>
        <DialogContent className="sm:max-w-[440px]">
          <DialogHeader>
            <DialogTitle>{t('payments.installment.addReceipt')}</DialogTitle>
          </DialogHeader>
          <MultiReceiptUpload
            value={added}
            onChange={setAdded}
            studentId={studentId}
            maxFiles={Math.max(10 - (receiptFor ? receiptsOf(receiptFor).length : 0), 1)}
          />
          <div className="flex justify-end gap-3">
            <Button variant="outline" onClick={() => setReceiptFor(null)}>
              {t('common.cancel')}
            </Button>
            <Button onClick={saveReceipts} disabled={saving || added.length === 0}>
              {saving ? t('common.loading') : t('common.save')}
            </Button>
          </div>
        </DialogContent>
      </Dialog>
    </div>
  );
}
