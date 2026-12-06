-- HanPyol: buying puyl in the Telegram bot (@hanpyolbot) (Davrbek, 2026-12-06).
-- The bot is the front door: a person links their Telegram to their HanPyol
-- account (by sharing their phone number), picks a pack with /puyl, pays by
-- the transfer the staff set in the CRM, taps «To'ladim», and the staff
-- approve or reject in their Telegram group with one tap. The phone apps on
-- the App Store / Google Play still sell nothing and never point here.
--
-- The bot runs as the service role (ish-tg-bot): these functions take the
-- worker and are callable by the service role only. The orders are the same
-- ish.topup_requests as the mini app's bank transfer (20261126120000), so the
-- CRM sees and decides them the same way.

-- ---------------------------------------------------------------------
-- Who a Telegram account is
-- ---------------------------------------------------------------------
-- The worker behind a Telegram account: the one whose «tg:<id>» notice token
-- it is (written at the mini app's sign-in, or by bot_link_telegram).
create or replace function ish.bot_worker(p_telegram_id bigint)
returns uuid
language sql
stable
security definer
set search_path = ish
as $$
  select t.user_id from ish.push_tokens t
  join ish.worker_profiles w on w.user_id = t.user_id
  where t.token = 'tg:' || p_telegram_id
$$;

-- The person shared their own phone number with the bot: the worker with that
-- number gets this Telegram account (notices and the bot's purchases).
-- Null when no worker has the number.
create or replace function ish.bot_link_telegram(p_telegram_id bigint, p_phone text)
returns uuid
language plpgsql
security definer
set search_path = ish
as $$
declare
  v_digits text := regexp_replace(coalesce(p_phone, ''), '\D', '', 'g');
  v_uid uuid;
begin
  if p_telegram_id is null or p_telegram_id <= 0 or char_length(v_digits) < 9 then
    raise exception 'INVALID';
  end if;
  select p.id into v_uid
  from ish.profiles p join ish.worker_profiles w on w.user_id = p.id
  where regexp_replace(coalesce(p.phone, ''), '\D', '', 'g') = v_digits
  order by p.created_at
  limit 1;
  if v_uid is null then
    return null;
  end if;
  insert into ish.push_tokens (token, user_id, app, platform, updated_at)
  values ('tg:' || p_telegram_id, v_uid, 'worker', 'telegram', now())
  on conflict (token) do update set user_id = excluded.user_id, updated_at = now();
  return v_uid;
end
$$;

-- ---------------------------------------------------------------------
-- Orders, for a given worker (the app's own functions use the same code)
-- ---------------------------------------------------------------------
create or replace function ish.start_topup_for(p_worker uuid, p_pyols integer)
returns jsonb
language plpgsql
security definer
set search_path = ish
as $$
declare
  v_won int;
  v_code text;
  v_row ish.topup_requests;
  v_letters constant text := '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';
begin
  if p_worker is null or not exists (select 1 from ish.worker_profiles where user_id = p_worker) then
    raise exception 'NOT_FOUND';
  end if;
  select (p ->> 'won')::int into v_won
  from jsonb_array_elements(ish.pyol_packs()) p where (p ->> 'pyols')::int = p_pyols;
  if v_won is null then
    raise exception 'INVALID';
  end if;
  perform ish.expire_topups();
  if (select count(*) from ish.topup_requests
      where worker_id = p_worker and status in ('unpaid', 'pending')) >= 3 then
    raise exception 'TOO_MANY';
  end if;
  loop
    v_code := 'HP' || (select string_agg(substr(v_letters, 1 + floor(random() * 32)::int, 1), '')
                       from generate_series(1, 4));
    exit when not exists (select 1 from ish.topup_requests where code = v_code);
  end loop;
  insert into ish.topup_requests (worker_id, pyols, amount_won, method, payer_name, status, code)
  values (p_worker, p_pyols, v_won, 'bank', v_code, 'unpaid', v_code)
  returning * into v_row;
  return ish.topup_json(v_row);
end
$$;

create or replace function ish.start_topup(p_pyols integer)
returns jsonb
language sql
security definer
set search_path = ish
as $$
  select ish.start_topup_for(ish.require_uid(), p_pyols)
$$;
revoke execute on function ish.start_topup(integer) from public, anon;
grant execute on function ish.start_topup(integer) to authenticated;

-- «To'ladim» / «Pul o'tkazdim». [p_alert]: tell the staff through the staff
-- alerts (the mini app); the bot tells its own staff group instead.
create or replace function ish.topup_paid_for(p_worker uuid, p_request uuid, p_alert boolean default true)
returns jsonb
language plpgsql
security definer
set search_path = ish
as $$
declare
  v_row ish.topup_requests;
begin
  select * into v_row from ish.topup_requests where id = p_request and worker_id = p_worker for update;
  if not found then
    raise exception 'NOT_FOUND';
  end if;
  if v_row.status = 'unpaid' and v_row.created_at < now() - interval '24 hours' then
    update ish.topup_requests set status = 'expired', decided_at = now() where id = p_request;
    raise exception 'EXPIRED';
  end if;
  if v_row.status = 'unpaid' then
    update ish.topup_requests set status = 'pending', paid_at = now() where id = p_request
    returning * into v_row;
    if p_alert then
      insert into ish.staff_alerts (kind, ref) values ('topup', p_request) on conflict do nothing;
      perform ish.staff_alerts_kick();
    end if;
  elsif v_row.status = 'expired' then
    raise exception 'EXPIRED';
  end if;
  return ish.topup_json(v_row);
end
$$;

create or replace function ish.topup_paid(p_request uuid)
returns jsonb
language sql
security definer
set search_path = ish
as $$
  select ish.topup_paid_for(ish.require_uid(), p_request, true)
$$;
revoke execute on function ish.topup_paid(uuid) from public, anon;
grant execute on function ish.topup_paid(uuid) to authenticated;

-- What the bot shows: the packs, the transfer details the staff set (CRM →
-- payment settings; never in the code) and the worker's open orders.
create or replace function ish.bot_topup_info(p_worker uuid)
returns jsonb
language sql
stable
security definer
set search_path = ish
as $$
  select jsonb_build_object(
    'packs', ish.pyol_packs(),
    'settings', coalesce((select jsonb_object_agg(key, value) from ish.payment_settings), '{}'::jsonb),
    'balance', coalesce((select balance from ish.coin_wallets where worker_id = p_worker), 0),
    'open', coalesce((select jsonb_agg(ish.topup_json(t) order by t.created_at desc)
                      from ish.topup_requests t
                      where t.worker_id = p_worker and t.status in ('unpaid', 'pending')), '[]'::jsonb))
$$;

-- One order, for the staff group's message.
create or replace function ish.bot_topup_card(p_request uuid)
returns jsonb
language sql
stable
security definer
set search_path = ish
as $$
  select ish.topup_json(t) || jsonb_build_object(
    'worker_id', t.worker_id, 'first_name', p.first_name, 'last_name', p.last_name, 'phone', p.phone)
  from ish.topup_requests t join ish.profiles p on p.id = t.worker_id
  where t.id = p_request
$$;

-- ---------------------------------------------------------------------
-- The staff's decision from the Telegram group (the bot checks that the person
-- who tapped is an admin of that group; [p_by] names them for the record)
-- ---------------------------------------------------------------------
create or replace function ish.bot_approve_topup(p_request uuid, p_by text)
returns jsonb
language plpgsql
security definer
set search_path = ish
as $$
declare
  v_req ish.topup_requests;
  v_balance int;
begin
  select * into v_req from ish.topup_requests where id = p_request for update;
  if not found then
    raise exception 'NOT_FOUND';
  end if;
  if v_req.status not in ('unpaid', 'pending', 'expired') then
    raise exception 'ALREADY_DECIDED';
  end if;
  update ish.topup_requests
  set status = 'approved', decided_at = now(), note = left('Telegram: ' || coalesce(p_by, '?'), 300)
  where id = p_request;
  v_balance := ish.coin_move(v_req.worker_id, v_req.pyols, 'topup', null, null,
                             'topup ' || v_req.amount_won || ' won by ' || v_req.method
                             || coalesce(' ' || v_req.code, '') || ' (Telegram: ' || coalesce(p_by, '?') || ')');
  return jsonb_build_object('worker_id', v_req.worker_id, 'pyols', v_req.pyols, 'balance', v_balance);
end
$$;

create or replace function ish.bot_reject_topup(p_request uuid, p_by text, p_note text)
returns uuid
language plpgsql
security definer
set search_path = ish
as $$
declare
  v_worker uuid;
begin
  update ish.topup_requests
  set status = 'rejected', decided_at = now(),
      note = left(btrim(coalesce(p_note, '')) || ' (Telegram: ' || coalesce(p_by, '?') || ')', 300)
  where id = p_request and status in ('unpaid', 'pending', 'expired')
  returning worker_id into v_worker;
  if v_worker is null then
    raise exception 'ALREADY_DECIDED';
  end if;
  return v_worker;
end
$$;

-- The bot only (service role).
do $$
declare f text;
begin
  foreach f in array array[
    'ish.bot_worker(bigint)', 'ish.bot_link_telegram(bigint, text)',
    'ish.start_topup_for(uuid, integer)', 'ish.topup_paid_for(uuid, uuid, boolean)',
    'ish.bot_topup_info(uuid)', 'ish.bot_topup_card(uuid)',
    'ish.bot_approve_topup(uuid, text)', 'ish.bot_reject_topup(uuid, text, text)']
  loop
    execute format('revoke execute on function %s from public, anon, authenticated', f);
    execute format('grant execute on function %s to service_role', f);
  end loop;
end
$$;
