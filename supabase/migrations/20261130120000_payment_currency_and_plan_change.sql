-- Mixed currencies on one payment account, and changing a student's tariff
-- with the money already paid moved along (Davrbek, 2026-11-30).
--
-- What was broken:
--
--  1. A student who paid 3,000,000 so'm towards the first payment could not
--     pay the rest in dollars (or the other way round). The CRM sent every
--     further transfer to the existing account in that account's currency,
--     and payments_idempotent_initial_deposit -- which swallows a second
--     initial_deposit insert -- overwrote the account's CURRENCY with the new
--     one while keeping paid_amount. 3,000,000 so'm would silently have become
--     $3,000,000 paid.
--
--  2. Changing the tariff (PREMIUM -> NO RISK) only changed profiles.
--     payment_plan. The PREMIUM accounts (3M + 10M so'm) stayed as debts and
--     the money already paid was not counted towards the new tariff.
--
-- How it works now:
--
--  * An account keeps ONE currency (what the student owes). A transfer can be
--    paid in either currency; the person entering it gives the exchange rate
--    of that moment (so'm for 1 USD). The transfer keeps what was really
--    received (original_amount, currency, exchange_rate) and `amount` is the
--    converted value in the account's currency -- so every existing sum over
--    payment_transactions.amount and payments.paid_amount stays correct.
--
--  * change_student_plan() switches the tariff and rebuilds the contract
--    accounts for it, moving every transfer already paid onto the new
--    accounts (converted with the given rate when the currency differs).

-- ---------------------------------------------------------------------------
-- 1. What was actually received, per transfer
-- ---------------------------------------------------------------------------
alter table public.payment_transactions
  add column if not exists currency text,
  add column if not exists original_amount numeric,
  add column if not exists original_gateway_fee numeric,
  add column if not exists exchange_rate numeric;

comment on column public.payment_transactions.currency is
  'Currency the money was actually received in. Null = same as the account (payments.currency).';
comment on column public.payment_transactions.original_amount is
  'Amount actually received, in payment_transactions.currency. `amount` is that value converted to the account currency.';
comment on column public.payment_transactions.original_gateway_fee is
  'Gateway fee in the received currency. `gateway_fee` is converted to the account currency.';
comment on column public.payment_transactions.exchange_rate is
  'So''m for 1 USD used for the conversion, set only when the received currency differs from the account currency.';

-- ---------------------------------------------------------------------------
-- 2. Conversion helper (UZS <-> USD, rate = so'm for 1 USD)
-- ---------------------------------------------------------------------------
create or replace function public.convert_payment_currency(
  p_amount numeric, p_from text, p_to text, p_rate numeric
)
returns numeric
language plpgsql
immutable
set search_path = public
as $$
declare
  v_from text := upper(coalesce(nullif(p_from, ''), 'UZS'));
  v_to   text := upper(coalesce(nullif(p_to, ''), 'UZS'));
begin
  if p_amount is null then
    return null;
  end if;
  if v_from = v_to then
    return p_amount;
  end if;
  if p_rate is null or p_rate <= 0 then
    raise exception 'Valyuta kursini kiriting (1 USD necha so''m)' using errcode = '22023';
  end if;
  if v_from = 'UZS' and v_to = 'USD' then
    return round(p_amount / p_rate, 2);
  elsif v_from = 'USD' and v_to = 'UZS' then
    return round(p_amount * p_rate, 0);
  end if;
  raise exception 'Noma''lum valyuta: % -> %', v_from, v_to using errcode = '22023';
end;
$$;

grant execute on function public.convert_payment_currency(numeric, text, text, numeric) to authenticated;

-- ---------------------------------------------------------------------------
-- 3. record_payment_installment: a transfer may be in the other currency
-- ---------------------------------------------------------------------------
drop function if exists public.record_payment_installment(uuid, numeric, date, text, numeric, text, text[]);

create or replace function public.record_payment_installment(
  p_payment_id    uuid,
  p_amount        numeric,
  p_paid_on       date default current_date,
  p_method        text default null,
  p_gateway_fee   numeric default 0,
  p_notes         text default null,
  p_receipt_urls  text[] default '{}'::text[],
  p_currency      text default null,
  p_exchange_rate numeric default null
)
returns table (
  transaction_id   uuid,
  new_paid_amount  numeric,
  payment_amount   numeric,
  was_completed    boolean,
  is_completed     boolean,
  credited_amount  numeric
)
language plpgsql
security invoker
set search_path = public
as $$
declare
  v_payment public.payments%rowtype;
  v_tx_id   uuid;
  v_new     numeric;
  v_cur     text;
  v_credit  numeric;
  v_fee     numeric;
  v_mixed   boolean;
begin
  if p_amount is null or p_amount <= 0 then
    raise exception 'Bo''lak summasi musbat bo''lishi kerak' using errcode = '22023';
  end if;

  select * into v_payment from public.payments where id = p_payment_id for update;
  if not found then
    raise exception 'To''lov hisobi topilmadi yoki unga ruxsat yo''q' using errcode = 'P0002';
  end if;
  if v_payment.status = 'refunded' then
    raise exception 'Qaytarilgan to''lovga bo''lak qo''shib bo''lmaydi' using errcode = '22023';
  end if;

  v_cur   := upper(coalesce(nullif(p_currency, ''), v_payment.currency, 'UZS'));
  v_mixed := v_cur <> upper(coalesce(v_payment.currency, 'UZS'));
  v_credit := public.convert_payment_currency(p_amount, v_cur, v_payment.currency, p_exchange_rate);
  v_fee    := public.convert_payment_currency(coalesce(p_gateway_fee, 0), v_cur, v_payment.currency, p_exchange_rate);

  insert into public.payment_transactions (
    payment_id, amount, payment_method, gateway_fee, notes,
    receipt_url, receipt_urls, paid_on, created_by,
    currency, original_amount, original_gateway_fee, exchange_rate
  ) values (
    p_payment_id, v_credit, p_method, v_fee, p_notes,
    nullif((coalesce(p_receipt_urls, '{}'::text[]))[1], ''),
    coalesce(p_receipt_urls, '{}'::text[]),
    coalesce(p_paid_on, current_date),
    auth.uid(),
    v_cur, p_amount, coalesce(p_gateway_fee, 0),
    case when v_mixed then p_exchange_rate end
  )
  returning id into v_tx_id;

  v_new := coalesce(v_payment.paid_amount, 0) + v_credit;

  -- payments_sync_status derives status/paid_at from paid_amount.
  update public.payments
     set paid_amount = v_new
   where id = p_payment_id;

  return query
    select v_tx_id,
           v_new,
           v_payment.amount,
           coalesce(v_payment.paid_amount, 0) >= v_payment.amount,
           v_new >= v_payment.amount,
           v_credit;
end;
$$;

comment on function public.record_payment_installment(uuid, numeric, date, text, numeric, text, text[], text, numeric) is
  'Adds one transfer (bo''lak) to a payment account and raises paid_amount by it, atomically. The transfer may be in the other currency; it is converted with p_exchange_rate (so''m for 1 USD).';

grant execute on function public.record_payment_installment(uuid, numeric, date, text, numeric, text, text[], text, numeric) to authenticated;

-- ---------------------------------------------------------------------------
-- 4. The initial_deposit guard must never re-label paid money
-- ---------------------------------------------------------------------------
create or replace function public.payments_idempotent_initial_deposit()
returns trigger
language plpgsql
set search_path to 'public'
as $$
declare
  v_existing public.payments%rowtype;
begin
  if new.payment_type <> 'initial_deposit' then
    return new;
  end if;

  select * into v_existing
    from public.payments
   where student_id = new.student_id
     and coalesce(application_id::text, '') = coalesce(new.application_id::text, '')
     and payment_type = 'initial_deposit'
     and coalesce(intake_id::text, '') = coalesce(coalesce(new.intake_id, public.current_default_intake_id())::text, '')
     and status <> 'refunded'
   limit 1;

  if not found then
    return new;
  end if;

  -- Money already sits on that account in its currency. Changing the label
  -- would turn 3,000,000 so'm into $3,000,000. The CRM adds a transfer (in
  -- either currency) to the existing account instead.
  if coalesce(v_existing.paid_amount, 0) > 0
     and upper(coalesce(v_existing.currency, 'UZS')) <> upper(coalesce(new.currency, 'UZS')) then
    raise exception 'Birinchi to''lov hisobi % da ochilgan va unga pul tushgan. Yangi to''lovni shu hisobga bo''lak qilib qo''shing (valyuta va kursni tanlab).', v_existing.currency
      using errcode = '22023';
  end if;

  update public.payments
     set amount      = new.amount,
         list_amount = new.list_amount,
         currency    = new.currency,
         due_date    = coalesce(new.due_date, due_date),
         notes       = coalesce(new.notes, notes),
         updated_at  = now()
   where id = v_existing.id;

  return null;  -- swallow the duplicate INSERT
end;
$$;

-- ---------------------------------------------------------------------------
-- 5. Change a student's tariff and move the money already paid
-- ---------------------------------------------------------------------------
-- p_accounts: the contract accounts of the NEW tariff, in order, e.g.
--   [{"payment_type":"initial_deposit","amount":5000,"list_amount":null,"currency":"USD","due_date":"2026-12-04"}]
-- (prices live in the web app's PAYMENT_PLANS, so the app sends them).
--
-- Every contract account of the student in this season (initial / remaining
-- payment, not "other", not refunded) is replaced by these. The existing rows
-- are reused in order -- so fund allocations, income distributions and
-- scheduled payments that point at them stay attached -- extra new ones are
-- inserted, and leftover old ones are removed after their links are moved.
-- Every transfer already paid is moved, in date order, onto the new accounts
-- (filling the first one first), converted with p_exchange_rate when its
-- currency differs from the new account's.
create or replace function public.change_student_plan(
  p_student_id    uuid,
  p_plan          text,
  p_mode          text,
  p_accounts      jsonb,
  p_exchange_rate numeric default null,
  p_intake_id     uuid default null
)
returns table (
  payment_id    uuid,
  payment_type  text,
  amount        numeric,
  currency      text,
  paid_amount   numeric,
  was_completed boolean,
  is_completed  boolean
)
language plpgsql
security definer
set search_path to 'public'
as $$
#variable_conflict use_column
declare
  v_old_ids    uuid[];
  v_target_ids uuid[] := '{}';
  v_was_done   boolean[] := '{}';
  v_done       boolean;
  v_acc        jsonb;
  v_i          int;
  v_n_acc      int;
  v_id         uuid;
  v_old        public.payments%rowtype;
  v_tx         record;
  v_t          int;
  v_paid       numeric[];
  v_amt        numeric[];
  v_cur        text[];
  v_credit     numeric;
  v_fee        numeric;
  v_src_cur    text;
  v_src_amt    numeric;
  v_src_fee    numeric;
  v_legacy     numeric;
  v_intake     uuid := coalesce(p_intake_id, public.current_default_intake_id());
begin
  if not (
    public.has_finance_access(auth.uid())
    or exists (
      select 1 from public.user_roles r
       where r.user_id = auth.uid()
         and r.role::text in ('owner', 'admin', 'call_operator', 'document_handler')
    )
  ) then
    raise exception 'Tarifni o''zgartirishga ruxsat yo''q' using errcode = '42501';
  end if;

  if p_accounts is null or jsonb_typeof(p_accounts) <> 'array' then
    raise exception 'Yangi tarif hisoblari berilmadi' using errcode = '22023';
  end if;
  v_n_acc := jsonb_array_length(p_accounts);

  update public.profiles
     set payment_plan = p_plan,
         payment_mode = coalesce(nullif(p_mode, ''), 'one_time'),
         updated_at   = now()
   where user_id = p_student_id;
  if not found then
    raise exception 'Talaba topilmadi' using errcode = 'P0002';
  end if;

  -- A free tariff (no accounts) only changes the plan; money already paid
  -- stays where it is so nobody's payment disappears.
  if v_n_acc = 0 then
    return;
  end if;

  -- Old contract accounts of this season, first payment first.
  select coalesce(array_agg(p.id order by
           case when p.payment_type in ('initial_deposit', 'first_payment', 'full_payment') then 0 else 1 end,
           p.created_at), '{}')
    into v_old_ids
    from public.payments p
   where p.student_id = p_student_id
     and p.payment_type in ('initial_deposit', 'first_payment', 'full_payment', 'remaining_payment')
     and p.status <> 'refunded'
     and (v_intake is null or p.intake_id = v_intake or p.intake_id is null);

  perform 1 from public.payments p where p.id = any(v_old_ids) for update;

  -- Legacy money: paid_amount with no transfer behind it (recorded before
  -- transfers were kept). Give it a transfer so it moves like the rest.
  for v_old in select * from public.payments p where p.id = any(v_old_ids) loop
    select coalesce(v_old.paid_amount, 0) - coalesce(sum(t.amount), 0)
      into v_legacy
      from public.payment_transactions t
     where t.payment_id = v_old.id;
    if v_legacy > 0 then
      insert into public.payment_transactions (
        payment_id, amount, gateway_fee, notes, paid_on, created_by, currency, original_amount
      ) values (
        v_old.id, v_legacy, 0, 'Oldingi yozuv (tarif o''zgarganda ko''chirildi)',
        coalesce((v_old.paid_at at time zone 'Asia/Tashkent')::date, (v_old.created_at at time zone 'Asia/Tashkent')::date),
        auth.uid(), v_old.currency, v_legacy
      );
    end if;
  end loop;

  -- Record on every transfer what was really received, before the accounts
  -- change currency: older transfers only carry the account's currency.
  update public.payment_transactions t
     set currency             = upper(coalesce(p.currency, 'UZS')),
         original_amount      = t.amount,
         original_gateway_fee = coalesce(t.gateway_fee, 0)
    from public.payments p
   where p.id = t.payment_id
     and t.payment_id = any(v_old_ids)
     and (t.original_amount is null or t.currency is null);

  -- Set up the new accounts, reusing old rows in order.
  for v_i in 0 .. v_n_acc - 1 loop
    v_acc := p_accounts -> v_i;
    if coalesce((v_acc ->> 'amount')::numeric, 0) <= 0 then
      raise exception 'Hisob summasi musbat bo''lishi kerak' using errcode = '22023';
    end if;

    if v_i < coalesce(array_length(v_old_ids, 1), 0) then
      v_id := v_old_ids[v_i + 1];
      select (p.status = 'completed') into v_done from public.payments p where p.id = v_id;
      v_was_done[v_i + 1] := coalesce(v_done, false);
      update public.payments p
         set payment_type = v_acc ->> 'payment_type',
             amount       = (v_acc ->> 'amount')::numeric,
             list_amount  = nullif(v_acc ->> 'list_amount', '')::numeric,
             currency     = upper(v_acc ->> 'currency'),
             due_date     = coalesce(nullif(v_acc ->> 'due_date', '')::timestamptz, p.due_date),
             paid_amount  = 0,
             paid_at      = null,
             status       = 'pending',
             updated_at   = now()
       where p.id = v_id;
    else
      insert into public.payments (
        student_id, payment_type, amount, list_amount, currency, paid_amount,
        status, due_date, intake_id, notes
      ) values (
        p_student_id, v_acc ->> 'payment_type', (v_acc ->> 'amount')::numeric,
        nullif(v_acc ->> 'list_amount', '')::numeric, upper(v_acc ->> 'currency'), 0,
        'pending', nullif(v_acc ->> 'due_date', '')::timestamptz, v_intake,
        'Tarif o''zgarganda ochildi'
      )
      returning id into v_id;
      if v_id is null then
        -- The initial_deposit guard swallowed it into an existing row.
        select p.id into v_id from public.payments p
         where p.student_id = p_student_id and p.payment_type = v_acc ->> 'payment_type'
           and p.status <> 'refunded'
         order by p.created_at desc limit 1;
      end if;
      v_was_done[v_i + 1] := false;
    end if;

    v_target_ids := v_target_ids || v_id;
    v_paid[v_i + 1] := 0;
    v_amt[v_i + 1]  := (v_acc ->> 'amount')::numeric;
    v_cur[v_i + 1]  := upper(v_acc ->> 'currency');
  end loop;

  -- Move every transfer, oldest first, filling the first account first.
  for v_tx in
    select t.*
      from public.payment_transactions t
     where t.payment_id = any(v_old_ids || v_target_ids)
     order by t.paid_on nulls last, t.created_at
  loop
    v_t := 1;
    while v_t < v_n_acc and v_paid[v_t] >= v_amt[v_t] loop
      v_t := v_t + 1;
    end loop;

    -- Always start from what was really received, so a so'm transfer moved
    -- onto a so'm account is never converted twice.
    v_src_cur := upper(coalesce(v_tx.currency, 'UZS'));
    v_src_amt := v_tx.original_amount;
    v_src_fee := coalesce(v_tx.original_gateway_fee, 0);

    if v_src_cur = v_cur[v_t] then
      v_credit := v_src_amt;
      v_fee    := v_src_fee;
    else
      -- Keep the rate the transfer was entered with when it was already a
      -- so'm<->dollar transfer; otherwise use today's rate given by staff.
      v_credit := public.convert_payment_currency(v_src_amt, v_src_cur, v_cur[v_t], coalesce(p_exchange_rate, v_tx.exchange_rate));
      v_fee    := public.convert_payment_currency(v_src_fee, v_src_cur, v_cur[v_t], coalesce(p_exchange_rate, v_tx.exchange_rate));
    end if;

    update public.payment_transactions t
       set payment_id           = v_target_ids[v_t],
           amount               = v_credit,
           gateway_fee          = v_fee,
           currency             = v_src_cur,
           original_amount      = v_src_amt,
           original_gateway_fee = v_src_fee,
           exchange_rate        = case when v_src_cur <> v_cur[v_t]
                                       then coalesce(p_exchange_rate, v_tx.exchange_rate) end
     where t.id = v_tx.id;

    v_paid[v_t] := v_paid[v_t] + v_credit;
  end loop;

  -- Old accounts not reused: keep their links, then remove them.
  update public.operational_fund_allocations a set payment_id = v_target_ids[1]
   where a.payment_id = any(v_old_ids) and not (a.payment_id = any(v_target_ids));
  update public.income_distributions d set payment_id = v_target_ids[1]
   where d.payment_id = any(v_old_ids) and not (d.payment_id = any(v_target_ids));
  update public.scheduled_payments s set linked_payment_id = v_target_ids[1]
   where s.linked_payment_id = any(v_old_ids) and not (s.linked_payment_id = any(v_target_ids));
  delete from public.payments p
   where p.id = any(v_old_ids) and not (p.id = any(v_target_ids));

  -- Final paid amounts (payments_sync_status sets status and paid_at).
  for v_i in 1 .. v_n_acc loop
    update public.payments p set paid_amount = v_paid[v_i] where p.id = v_target_ids[v_i];
  end loop;

  return query
    select p.id, p.payment_type, p.amount, p.currency, p.paid_amount,
           v_was_done[array_position(v_target_ids, p.id)],
           p.status = 'completed'
      from public.payments p
     where p.id = any(v_target_ids)
     order by array_position(v_target_ids, p.id);
end;
$$;

comment on function public.change_student_plan(uuid, text, text, jsonb, numeric, uuid) is
  'Switches a student''s tariff and rebuilds the season''s contract accounts, moving every paid transfer onto them (converted with p_exchange_rate, so''m for 1 USD, when the currency differs).';

revoke all on function public.change_student_plan(uuid, text, text, jsonb, numeric, uuid) from public, anon;
grant execute on function public.change_student_plan(uuid, text, text, jsonb, numeric, uuid) to authenticated;
