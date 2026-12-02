#!/usr/bin/env python3
"""HanPyol's App Store listing through the App Store Connect API (2026-12-02).

  check   prints what App Store Connect holds now (nothing is changed)
  apply   writes the listing from hanguk_ish/ios/appstore/ (see listing.json)

Nothing here submits the app for review: that stays a person's decision.
Never prints keys. Env as ios_signing.py: ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_P8.
"""
import argparse
import hashlib
import json
import os
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from ios_signing import Api  # noqa: E402

SUMMARY = os.environ.get("GITHUB_STEP_SUMMARY", "/dev/null")


def say(line=""):
    print(line)
    with open(SUMMARY, "a") as f:
        f.write(line + "\n")


def app_of(api, bundle_id):
    apps = api.call("GET", "/apps", params={"filter[bundleId]": bundle_id})["data"]
    apps = [a for a in apps if a["attributes"]["bundleId"] == bundle_id]
    if not apps:
        raise SystemExit(f"::error::No App Store Connect app for {bundle_id}")
    return apps[0]


def check(api, app):
    a = app["attributes"]
    say(f"### {a['name']} ({a['bundleId']}), id {app['id']}")
    say(f"- primary locale: {a.get('primaryLocale')}, content rights: {a.get('contentRightsDeclaration')}")
    for info in api.call("GET", f"/apps/{app['id']}/appInfos")["data"]:
        ia = info["attributes"]
        say(f"- appInfo {info['id']}: state {ia.get('state') or ia.get('appStoreState')}, age rating {ia.get('appStoreAgeRating')}")
        cat = api.call("GET", f"/appInfos/{info['id']}/primaryCategory")
        say(f"  - primary category: {(cat.get('data') or {}).get('id')}")
        for loc in api.call("GET", f"/appInfos/{info['id']}/appInfoLocalizations")["data"]:
            la = loc["attributes"]
            say(f"  - {la['locale']}: name «{la.get('name')}», subtitle «{la.get('subtitle')}», privacy {la.get('privacyPolicyUrl')}")
    for v in api.call("GET", f"/apps/{app['id']}/appStoreVersions", params={"limit": 10})["data"]:
        va = v["attributes"]
        say(f"- version {va['versionString']} ({va['platform']}): {va.get('appStoreState')} / {va.get('appVersionState')}, id {v['id']}")
        build = api.call("GET", f"/appStoreVersions/{v['id']}/build").get("data")
        say(f"  - build: {build['id'] if build else 'none'}")
        for loc in api.call("GET", f"/appStoreVersions/{v['id']}/appStoreVersionLocalizations")["data"]:
            la = loc["attributes"]
            say(f"  - {la['locale']}: description {len(la.get('description') or '')} chars, keywords «{la.get('keywords')}», support {la.get('supportUrl')}")
            for s in api.call("GET", f"/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets")["data"]:
                n = len(api.call("GET", f"/appScreenshotSets/{s['id']}/appScreenshots")["data"])
                say(f"    - screenshots {s['attributes']['screenshotDisplayType']}: {n}")
        try:
            rd = api.call("GET", f"/appStoreVersions/{v['id']}/appStoreReviewDetail").get("data")
            say(f"  - review detail: {'set' if rd else 'none'}")
        except SystemExit as e:
            say(f"  - review detail: ? {e}")
    for b in api.call("GET", "/builds", params={"filter[app]": app["id"], "limit": 10, "sort": "-uploadedDate"})["data"]:
        ba = b["attributes"]
        say(f"- build {ba['version']}: {ba.get('processingState')}, uploaded {ba.get('uploadedDate')}, expired {ba.get('expired')}")
    try:
        ps = api.call("GET", f"/apps/{app['id']}/appPriceSchedule").get("data")
        say(f"- price schedule: {'set' if ps else 'none'}")
    except SystemExit as e:
        say(f"- price schedule: none ({str(e)[:120]})")
    try:
        av = api.call("GET", f"/apps/{app['id']}/appAvailabilityV2").get("data")
        say(f"- availability: {'set' if av else 'none'}")
    except SystemExit as e:
        say(f"- availability: none ({str(e)[:120]})")
    iaps = api.call("GET", f"/apps/{app['id']}/inAppPurchasesV2", params={"limit": 20})["data"]
    say(f"- in-app purchases: {len(iaps)}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["check", "apply"])
    ap.add_argument("--bundle-id", default="uz.hanguk.ish")
    a = ap.parse_args()
    api = Api()
    app = app_of(api, a.bundle_id)
    if a.mode == "check":
        check(api, app)
    else:
        raise SystemExit("apply: not yet")


if __name__ == "__main__":
    main()
