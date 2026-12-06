-- Buying puyl in the Telegram bot (2026-12-06): link by phone, order, «To'ladim»,
-- the staff group approves once or rejects; service role only.
select tests.as_admin();
update ish.coin_wallets set balance = 0 where worker_id = '00000000-0000-0000-0000-0000000000a1';

-- Not linked yet: the bot does not know the person.
select tests.eq(ish.bot_worker(5550001) is null, true, 'an unknown Telegram account');
-- The shared number finds the worker (any formatting), and links the account.
select tests.eq(ish.bot_link_telegram(5550001, '+82 10-0000-0001'), '00000000-0000-0000-0000-0000000000a1'::uuid,
                'the phone number finds the worker');
select tests.eq(ish.bot_worker(5550001), '00000000-0000-0000-0000-0000000000a1'::uuid, 'linked');
select tests.eq((select platform from ish.push_tokens where token = 'tg:5550001'), 'telegram',
                'the bot also tells them the news');
select tests.eq(ish.bot_link_telegram(5550002, '+82 10 9999 9999') is null, true, 'no worker with that number');
select tests.throws($$select ish.bot_link_telegram(5550003, '12')$$, 'INVALID', 'not a phone number');

-- An order for 30 P: the same order as the mini app's.
create temp table t_bot on commit drop as
  select ish.start_topup_for('00000000-0000-0000-0000-0000000000a1', 30) as o;
select tests.eq((select (o ->> 'amount_won')::int from t_bot), 3300, '3 300 won');
select tests.eq(jsonb_array_length(ish.bot_topup_info('00000000-0000-0000-0000-0000000000a1') -> 'open'), 1,
                'the bot shows the open order');
select tests.throws($$select ish.start_topup_for('00000000-0000-0000-0000-0000000000a1', 31)$$, 'INVALID',
                    'no such pack');

-- «To'ladim» from the bot: pending, no staff-alert row (the bot tells its group).
select tests.eq(ish.topup_paid_for('00000000-0000-0000-0000-0000000000a1', (select (o ->> 'id')::uuid from t_bot), false)
                ->> 'status', 'pending', 'waiting for the staff');
select tests.eq((select count(*)::int from ish.staff_alerts where ref = (select (o ->> 'id')::uuid from t_bot)), 0,
                'the bot''s own group message instead');
select tests.throws(format('select ish.topup_paid_for(%L, %L, false)', '00000000-0000-0000-0000-0000000000a2',
                           (select o ->> 'id' from t_bot)), 'NOT_FOUND', 'not someone else''s order');
select tests.eq(ish.bot_topup_card((select (o ->> 'id')::uuid from t_bot)) ->> 'first_name', 'Aziz',
                'the group sees who');

-- The group approves: 30 P once.
select tests.eq((ish.bot_approve_topup((select (o ->> 'id')::uuid from t_bot), '@staff1') ->> 'balance')::int, 30,
                'approved: 30 P');
select tests.throws(format('select ish.bot_approve_topup(%L, %L)', (select o ->> 'id' from t_bot), '@staff2'),
                    'ALREADY_DECIDED', 'a second tap gives nothing');
select tests.throws(format('select ish.bot_reject_topup(%L, %L, %L)', (select o ->> 'id' from t_bot), '@staff2', 'x'),
                    'ALREADY_DECIDED', 'nor can it be rejected then');
select tests.eq((select note from ish.topup_requests where id = (select (o ->> 'id')::uuid from t_bot)),
                'Telegram: @staff1', 'who approved is kept');

-- A rejected order: the worker is told (the usual notice).
create temp table t_bot2 on commit drop as
  select ish.start_topup_for('00000000-0000-0000-0000-0000000000a1', 100) as o;
select tests.eq(ish.bot_reject_topup((select (o ->> 'id')::uuid from t_bot2), '@staff1', 'Pul kelmadi'),
                '00000000-0000-0000-0000-0000000000a1'::uuid, 'rejected');
select tests.eq((select count(*)::int from ish.notifications
                 where user_id = '00000000-0000-0000-0000-0000000000a1' and kind = 'topup_rejected'
                   and created_at >= now() - interval '1 minute'), 1, 'the worker is told');

-- The app's own functions still work as before.
select tests.as_user('00000000-0000-0000-0000-0000000000a1');
select tests.eq(ish.start_topup(30) ->> 'status', 'unpaid', 'the mini app still orders');

-- Nobody but the bot (service role) calls the bot's functions.
select tests.throws($$select ish.bot_worker(5550001)$$, 'permission denied', 'not a signed-in person');
select tests.throws($$select ish.bot_approve_topup(gen_random_uuid(), 'x')$$, 'permission denied',
                    'nor approve');
select tests.as_admin();
set local role service_role;
select tests.eq(ish.bot_worker(5550001), '00000000-0000-0000-0000-0000000000a1'::uuid, 'the bot can');
reset role;
