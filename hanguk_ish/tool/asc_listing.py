#!/usr/bin/env python3
"""HanPyol's App Store listing through the App Store Connect API (2026-12-02).

  check   prints what App Store Connect holds now (nothing is changed)
  apply   writes the listing from hanguk_ish/ios/appstore/ (see listing.json)

  submit  sends the prepared version to App Review — run only on the
          owner's explicit yes (2026-12-03: «xa ikkalasiga ham»).
Never prints keys. Env as ios_signing.py: ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_P8.
"""
import argparse
import hashlib
import json
import os
import sys
import time

import requests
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


ROOT = Path(__file__).resolve().parents[1]


def one(api, path, **params):
    return (api.call("GET", path, params=params or None).get("data")) or None


def upsert_loc(api, kind, parent_rel, parent_type, parent_id, locale, attrs, existing):
    """appInfoLocalizations / appStoreVersionLocalizations: update or create."""
    for loc in existing:
        if loc["attributes"]["locale"] == locale:
            api.call("PATCH", f"/{kind}/{loc['id']}", json={"data": {"type": kind, "id": loc["id"], "attributes": attrs}})
            return loc["id"]
    made = api.call("POST", f"/{kind}", json={"data": {"type": kind, "attributes": {"locale": locale, **attrs},
        "relationships": {parent_rel: {"data": {"type": parent_type, "id": parent_id}}}}})["data"]
    return made["id"]


def upload_screens(api, loc_id, folder):
    files = sorted(Path(folder).glob("*.png"))
    if not files:
        say(f"  - no screenshots in {folder}")
        return
    sets = api.call("GET", f"/appStoreVersionLocalizations/{loc_id}/appScreenshotSets")["data"]
    target = next((s for s in sets if s["attributes"]["screenshotDisplayType"] == "APP_IPHONE_67"), None)
    if target:
        for old in api.call("GET", f"/appScreenshotSets/{target['id']}/appScreenshots")["data"]:
            api.call("DELETE", f"/appScreenshots/{old['id']}")
    else:
        target = api.call("POST", "/appScreenshotSets", json={"data": {"type": "appScreenshotSets",
            "attributes": {"screenshotDisplayType": "APP_IPHONE_67"},
            "relationships": {"appStoreVersionLocalization": {"data": {"type": "appStoreVersionLocalizations", "id": loc_id}}}}})["data"]
    for f in files:
        data = f.read_bytes()
        shot = api.call("POST", "/appScreenshots", json={"data": {"type": "appScreenshots",
            "attributes": {"fileName": f.name, "fileSize": len(data)},
            "relationships": {"appScreenshotSet": {"data": {"type": "appScreenshotSets", "id": target["id"]}}}}})["data"]
        for op in shot["attributes"]["uploadOperations"]:
            part = data[op["offset"]:op["offset"] + op["length"]]
            headers = {h["name"]: h["value"] for h in op.get("requestHeaders", [])}
            r = requests.request(op["method"], op["url"], data=part, headers=headers, timeout=120)
            if r.status_code >= 300:
                raise SystemExit(f"::error::screenshot upload {f.name} → {r.status_code}")
        api.call("PATCH", f"/appScreenshots/{shot['id']}", json={"data": {"type": "appScreenshots", "id": shot["id"],
            "attributes": {"uploaded": True, "sourceFileChecksum": hashlib.md5(data).hexdigest()}}})
    say(f"  - {len(files)} screenshots uploaded")


def soft(label, fn):
    """A step that may be refused (Apple changes some forms): report, go on."""
    try:
        fn()
        say(f"- {label}: done")
        return True
    except SystemExit as e:
        say(f"- {label}: NOT done — {str(e)[:1500]}")
        return False


def apply(api, app):
    spec = json.loads((ROOT / "ios/appstore/listing.json").read_text())
    shots = Path(os.environ.get("SCREENS_DIR", ROOT / "build/appstore"))
    contact = {k: os.environ.get(k, "").strip() for k in ("REVIEW_FIRST", "REVIEW_LAST", "REVIEW_PHONE", "REVIEW_EMAIL", "REVIEW_CODE")}
    app_id = app["id"]
    say(f"### Applying the listing to {app['attributes']['name']}")

    soft("content rights", lambda: api.call("PATCH", f"/apps/{app_id}", json={"data": {"type": "apps", "id": app_id,
        "attributes": {"contentRightsDeclaration": spec["content_rights"]}}}))

    infos = api.call("GET", f"/apps/{app_id}/appInfos")["data"]
    info = next(i for i in infos if (i["attributes"].get("state") or i["attributes"].get("appStoreState")) != "READY_FOR_DISTRIBUTION")
    soft("categories", lambda: api.call("PATCH", f"/appInfos/{info['id']}", json={"data": {"type": "appInfos", "id": info["id"],
        "relationships": {"primaryCategory": {"data": {"type": "appCategories", "id": spec["primary_category"]}},
                          "secondaryCategory": {"data": {"type": "appCategories", "id": spec["secondary_category"]}}}}}))
    info_locs = api.call("GET", f"/appInfos/{info['id']}/appInfoLocalizations")["data"]
    for locale, L in spec["locales"].items():
        soft(f"app info {locale}", lambda locale=locale, L=L: upsert_loc(api, "appInfoLocalizations", "appInfo", "appInfos", info["id"], locale,
            {"name": L["name"], "subtitle": L["subtitle"], "privacyPolicyUrl": spec["privacy_url"]}, info_locs))

    def age():
        decl = api.call("GET", f"/appInfos/{info['id']}/ageRatingDeclaration")["data"]
        # Apple's 2025 questions must come in the same request as the old ones.
        api.call("PATCH", f"/ageRatingDeclarations/{decl['id']}", json={"data": {"type": "ageRatingDeclarations", "id": decl["id"],
            "attributes": {**spec["age_rating"], **spec["age_rating_2025"]}}})
    soft("age rating", age)

    versions = api.call("GET", f"/apps/{app_id}/appStoreVersions", params={"filter[platform]": "IOS", "limit": 10})["data"]
    version = next(v for v in versions if v["attributes"].get("appStoreState") in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED", "METADATA_REJECTED"))
    vid = version["id"]
    soft("version number and copyright", lambda: api.call("PATCH", f"/appStoreVersions/{vid}", json={"data": {"type": "appStoreVersions", "id": vid,
        "attributes": {"versionString": spec["version"], "copyright": spec["copyright"], "releaseType": "MANUAL"}}}))
    ver_locs = api.call("GET", f"/appStoreVersions/{vid}/appStoreVersionLocalizations")["data"]
    for locale, L in spec["locales"].items():
        ok = {}
        def write(locale=locale, L=L):
            ok["id"] = upsert_loc(api, "appStoreVersionLocalizations", "appStoreVersion", "appStoreVersions", vid, locale, {
                "description": L["description"], "keywords": L["keywords"], "promotionalText": L["promotional_text"],
                "supportUrl": spec["support_url"]}, ver_locs)
        if soft(f"texts {locale}", write):
            soft(f"screenshots {locale}", lambda: upload_screens(api, ok["id"], shots / L["screens"]))

    if all(contact.values()):
        r = spec["review"]
        attrs = {"contactFirstName": contact["REVIEW_FIRST"], "contactLastName": contact["REVIEW_LAST"],
                 "contactPhone": contact["REVIEW_PHONE"], "contactEmail": contact["REVIEW_EMAIL"],
                 "demoAccountRequired": True, "demoAccountName": r["demo_phone_typed"], "demoAccountPassword": contact["REVIEW_CODE"],
                 "notes": r["notes"].replace("{phone}", r["demo_phone_typed"]).replace("{code}", contact["REVIEW_CODE"])}
        def review():
            rd = api.call("GET", f"/appStoreVersions/{vid}/appStoreReviewDetail").get("data")
            if rd:
                api.call("PATCH", f"/appStoreReviewDetails/{rd['id']}", json={"data": {"type": "appStoreReviewDetails", "id": rd["id"], "attributes": attrs}})
            else:
                api.call("POST", "/appStoreReviewDetails", json={"data": {"type": "appStoreReviewDetails", "attributes": attrs,
                    "relationships": {"appStoreVersion": {"data": {"type": "appStoreVersions", "id": vid}}}}})
        soft("App Review contact and demo sign-in", review)
    else:
        say("- App Review contact: skipped (REVIEW_* not given)")

    def availability():
        terr = []
        url = "/territories"
        params = {"limit": 200}
        terr = [t["id"] for t in api.call("GET", url, params=params)["data"]]
        included = [{"type": "territoryAvailabilities", "id": f"${{{t}}}", "attributes": {"available": True},
                     "relationships": {"territory": {"data": {"type": "territories", "id": t}}}} for t in terr]
        api.s.headers["Content-Type"] = "application/json"
        r = api.s.post("https://api.appstoreconnect.apple.com/v2/appAvailabilities", timeout=60, json={"data": {
            "type": "appAvailabilities", "attributes": {"availableInNewTerritories": True},
            "relationships": {"app": {"data": {"type": "apps", "id": app_id}},
                              "territoryAvailabilities": {"data": [{"type": "territoryAvailabilities", "id": i["id"]} for i in included]}}},
            "included": included})
        if r.status_code >= 400:
            raise SystemExit(f"{r.status_code} {r.text[:300]}")
        say(f"  - {len(terr)} territories")
    try:
        have = api.call("GET", f"/apps/{app_id}/appAvailabilityV2").get("data")
    except SystemExit:
        have = None
    if have:
        say("- availability: already set")
    else:
        soft("availability (all countries)", availability)

    def attach():
        builds = api.call("GET", "/builds", params={"filter[app]": app_id, "filter[preReleaseVersion.version]": spec["version"],
            "filter[processingState]": "VALID", "sort": "-uploadedDate", "limit": 1})["data"]
        if not builds:
            raise SystemExit(f"no processed build of {spec['version']} yet")
        api.call("PATCH", f"/appStoreVersions/{vid}/relationships/build", json={"data": {"type": "builds", "id": builds[0]["id"]}})
        say(f"  - build {builds[0]['attributes']['version']}")
    soft("build", attach)
    say("")
    say("Not done here (Apple has no API for it): App Privacy answers — App Store Connect → HanPyol → App Privacy.")
    say("Nothing was submitted for review.")


def ensure_free(api, app):
    """A free price schedule (base territory USA), when the app has none."""
    try:
        manual = api.call("GET", f"/appPriceSchedules/{app['id']}/manualPrices", params={"limit": 1})["data"]
    except SystemExit:
        manual = []
    if manual:
        say("- price: already set")
        return
    points = api.call("GET", f"/apps/{app['id']}/appPricePoints", params={"filter[territory]": "USA", "limit": 200})["data"]
    free = next(p for p in points if float(p["attributes"]["customerPrice"]) == 0.0)
    api.call("POST", "/appPriceSchedules", json={
        "data": {"type": "appPriceSchedules", "relationships": {
            "app": {"data": {"type": "apps", "id": app["id"]}},
            "baseTerritory": {"data": {"type": "territories", "id": "USA"}},
            "manualPrices": {"data": [{"type": "appPrices", "id": "${free}"}]}}},
        "included": [{"type": "appPrices", "id": "${free}", "attributes": {"startDate": None},
                      "relationships": {"appPricePoint": {"data": {"type": "appPricePoints", "id": free["id"]}}}}]})
    say("- price: set to free")


def submit(api, app):
    """Sends the version waiting in PREPARE_FOR_SUBMISSION to App Review."""
    versions = [v for v in api.call("GET", f"/apps/{app['id']}/appStoreVersions", params={"limit": 10})["data"]
                if v["attributes"]["appStoreState"] in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED")]
    if not versions:
        raise SystemExit("::error::No version is waiting to be submitted.")
    v = versions[0]
    build = api.call("GET", f"/appStoreVersions/{v['id']}/build").get("data")
    if not build:
        raise SystemExit("::error::The version has no build attached.")
    say(f"### Submitting {v['attributes']['versionString']} (build id {build['id']})")
    ensure_free(api, app)
    open_subs = api.call("GET", f"/apps/{app['id']}/reviewSubmissions",
                         params={"filter[platform]": "IOS", "filter[state]": "READY_FOR_REVIEW"})["data"]
    if open_subs:
        sub = open_subs[0]
    else:
        sub = api.call("POST", "/reviewSubmissions", json={"data": {"type": "reviewSubmissions",
            "attributes": {"platform": "IOS"},
            "relationships": {"app": {"data": {"type": "apps", "id": app["id"]}}}}})["data"]
    items = api.call("GET", f"/reviewSubmissions/{sub['id']}/items")["data"]
    if not items:
        api.call("POST", "/reviewSubmissionItems", json={"data": {"type": "reviewSubmissionItems",
            "relationships": {"reviewSubmission": {"data": {"type": "reviewSubmissions", "id": sub["id"]}},
                              "appStoreVersion": {"data": {"type": "appStoreVersions", "id": v["id"]}}}}})
    done = api.call("PATCH", f"/reviewSubmissions/{sub['id']}", json={"data": {"type": "reviewSubmissions", "id": sub["id"],
        "attributes": {"submitted": True}}})["data"]
    say(f"- review submission {sub['id']}: {done['attributes'].get('state')}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["check", "apply", "submit"])
    ap.add_argument("--bundle-id", default="uz.hanguk.ish")
    a = ap.parse_args()
    api = Api()
    app = app_of(api, a.bundle_id)
    if a.mode == "check":
        check(api, app)
    elif a.mode == "submit":
        submit(api, app)
    else:
        apply(api, app)


if __name__ == "__main__":
    main()
