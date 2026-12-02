#!/usr/bin/env python3
"""The App Review sign-in for HanPyol (2026-12-02): adds one test phone
number with a fixed code to Supabase Auth (Test OTP — no SMS is sent), keeping
any test numbers already there. Prints no codes.

Env: SUPABASE_ACCESS_TOKEN, SUPABASE_PROJECT_ID, REVIEW_PHONE_E164 (digits,
e.g. 821020261202), REVIEW_CODE (6 digits).
"""
import os
import sys

import requests

ref = os.environ["SUPABASE_PROJECT_ID"]
url = f"https://api.supabase.com/v1/projects/{ref}/config/auth"
h = {"Authorization": f"Bearer {os.environ['SUPABASE_ACCESS_TOKEN'].strip()}"}
phone = os.environ["REVIEW_PHONE_E164"].lstrip("+")
code = os.environ["REVIEW_CODE"]

r = requests.get(url, headers=h, timeout=60)
if r.status_code >= 400:
    sys.exit(f"::error::GET auth config → {r.status_code}")
cfg = r.json()
pairs = dict(p.split("=", 1) for p in (cfg.get("sms_test_otp") or "").split(",") if "=" in p)
pairs[phone] = code
until = max(cfg.get("sms_test_otp_valid_until") or "", "2027-06-30T00:00:00Z")
body = {"sms_test_otp": ",".join(f"{k}={v}" for k, v in pairs.items()), "sms_test_otp_valid_until": until}
r = requests.patch(url, headers=h, json=body, timeout=60)
if r.status_code >= 400:
    sys.exit(f"::error::PATCH auth config → {r.status_code} {r.text[:200]}")
print(f"Test sign-in ready: {len(pairs)} test number(s), valid until {until[:10]}. Phone auth enabled: {cfg.get('external_phone_enabled')}")
