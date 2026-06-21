#!/usr/bin/env python3
"""Capture the existing Google session from Chrome Beta into a Playwright
storage_state.json that NotebookLM can use — without re-typing a password and
without touching the real browser profile (we work on a throwaway copy)."""
import json, shutil, sys
from pathlib import Path

HOME = Path.home()
SRC = HOME / "Library/Application Support/Google/Chrome Beta"
TMP = Path("/tmp/nlm-beta-capture")
OUT = HOME / ".notebooklm/profiles/default/storage_state.json"
CHANNEL = "chrome-beta"

# 1) clone just the bits needed to load the session (no caches) ----------------
if TMP.exists():
    shutil.rmtree(TMP)
(TMP / "Default").mkdir(parents=True)
for rel in ["Local State"]:
    s = SRC / rel
    if s.exists():
        shutil.copy2(s, TMP / rel)
for rel in ["Cookies", "Cookies-journal", "Preferences", "Secure Preferences",
            "Network/Cookies", "Network/Cookies-journal"]:
    s = SRC / "Default" / rel
    if s.exists():
        d = TMP / "Default" / rel
        d.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(s, d)
print(f"[1/3] cloned Beta profile snapshot -> {TMP}", flush=True)

# 2) launch the REAL Chrome Beta binary on the copy so it decrypts its own
#    cookies, visit NotebookLM, then export the session -------------------------
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    ctx = p.chromium.launch_persistent_context(
        user_data_dir=str(TMP),
        channel=CHANNEL,
        headless=False,
        args=["--no-first-run", "--no-default-browser-check"],
    )
    print("[2/3] Chrome Beta launched (visible) on snapshot; loading notebooklm.google.com ...", flush=True)
    page = ctx.pages[0] if ctx.pages else ctx.new_page()
    try:
        page.goto("https://notebooklm.google.com/", wait_until="domcontentloaded", timeout=60000)
    except Exception as e:
        print("  (navigation note:", e, ")", flush=True)
    page.wait_for_timeout(5000)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    ctx.storage_state(path=str(OUT))
    ctx.close()

# 3) report what we captured ---------------------------------------------------
st = json.loads(OUT.read_text())
cookies = st.get("cookies", [])
gdoms = sorted({c["domain"] for c in cookies if "google" in c["domain"]})
names = {c["name"] for c in cookies if c["domain"].endswith("google.com")}
key_cookies = [n for n in ["SID", "SAPISID", "SSID", "HSID", "APISID", "__Secure-1PSID"] if n in names]
print(f"[3/3] wrote {OUT}", flush=True)
print(f"      total cookies: {len(cookies)}", flush=True)
print(f"      google domains: {gdoms[:12]}", flush=True)
print(f"      key auth cookies present: {key_cookies}", flush=True)
print("OK" if "SID" in names or "__Secure-1PSID" in names else "WARN: no SID cookie found", flush=True)
