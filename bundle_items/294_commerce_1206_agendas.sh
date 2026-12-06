#!/usr/bin/env bash
# Bundle item 294 commerce_1206_agendas (thread "Site: Add Commerce and Industry committee", 6 Dec 2569; also covers item 307)
# STATUS: READY 6 Dec 2569; routine content only (no design change); every Senate file used is Rpublic=1.
#   main 36 (Tue 8 Dec, 10.00, CA 330): adds the agenda PDF ref 11325364 (ระเบียบวาระ). The card's agenda wording already matches
#     it (3.1 subcommittee and working-group progress; 3.2 the halal certification complaint with the complainant invited); no text change.
#   smegov sub 19 (Tue 1 Dec, 10.00, CB 311): adds the agenda PDF ref 11325447 (ระเบียบวาระ).
#   industry sub 18 (Mon 16 Nov): the Senate replaced the notice; link 11175313 -> 11294026 (item 307). Same letter ว1024 of 13 Nov,
#     word for word: date, time, room and agenda are unchanged, so no text change.
# Surgical like items 217/233: DATA, SUBS, TL, EZ.cal, UPDATED lines + meetings.json / sub-smegov.json / sub-industry.json,
# then meeting_pages.py rebuilds m/*.html. Videos (36 PRE, 35 pre/post) and the listen audio are untouched.
# Runs after bundle 71 (item 277 touches only commerce/2569/audio). Self-contained, md5-checked. Idempotent; no git, no network.
set -euo pipefail
: "${HUB:?HUB not set}"; BUILD=${BUILD:-/mnt/project-files/archive/build}
T=294_commerce_1206_agendas
M="$HUB/commerce/2569"
for f in index.html meetings.json sub-smegov.html sub-smegov.json sub-industry.html sub-industry.json; do
  test -f "$M/$f" || { echo "$T: $M/$f missing" >&2; exit 1; }; done
grep -q 'ref=11293497' "$M/meetings.json" || { echo "$T: item 266 (main 36 card) must run first" >&2; exit 1; }
PAY="$(mktemp -d)"; trap 'rm -rf "$PAY"' EXIT
base64 -d > "$PAY/p.tgz" <<'B64'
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
e91et9ft9b+//gvM6TbvAHgAAA==
B64
tar -xzf "$PAY/p.tgz" -C "$PAY"; rm -f "$PAY/p.tgz"
test "$(md5sum < "$PAY/payload_294.json" | cut -c1-32)" = 6f66db9e05a641d81b734f58d1470613 || { echo "$T: embedded payload damaged" >&2; exit 1; }
test "$(md5sum < "$PAY/apply.py" | cut -c1-32)" = 0c5dcf8cfb38ea6f168b87ae430b8a97 || { echo "$T: embedded apply.py damaged" >&2; exit 1; }
test "$(md5sum < "$PAY/meeting_pages.py" | cut -c1-32)" = 6a115e8dce53e6b83bd9db5a477f1f55 || { echo "$T: embedded meeting_pages.py damaged" >&2; exit 1; }
python3 "$PAY/apply.py" "$M" "$PAY/payload_294.json"
MP="$BUILD/meeting_pages.py"; test -s "$MP" || MP="$PAY/meeting_pages.py"
python3 "$MP" "$M" >/dev/null
python3 - "$M" <<'PY'
import json, sys
M = sys.argv[1]; dec = json.JSONDecoder()
def val(p, c):
    for l in open(p, encoding="utf-8").read().split("\n"):
        if l.startswith(c): return dec.raw_decode(l[len(c):])[0]
    raise SystemExit("294: " + c + " missing in " + p)
def refs(e): return [d["url"].rsplit("ref=", 1)[-1] for d in e.get("docs", [])]
def cks(e): return sorted(v["ck"] for v in (e.get("media") or {}).get("videos") or [])
for page, js, n, want, gone in (("index.html", "meetings.json", 36, ["11293497", "11325364"], []),
                                ("sub-smegov.html", "sub-smegov.json", 19, ["11254314", "11325447"], []),
                                ("sub-industry.html", "sub-industry.json", 18, ["11294026"], ["11175313"])):
    for s in ({m["n"]: m for m in val(f"{M}/{page}", "const DATA=")}, {m["n"]: m for m in json.load(open(f"{M}/{js}", encoding="utf-8"))}):
        r = refs(s[n]); assert all(x in r for x in want) and not any(x in r for x in gone) and len(r) == len(set(r)), f"294: {page} {n} docs {r}"
    if page != "index.html":
        g = {m["n"]: m for m in [x for x in val(f"{M}/index.html", "const SUBS=") if x["key"] == page[4:-5]][0]["meetings"]}
        r = refs(g[n]); assert all(x in r for x in want) and not any(x in r for x in gone), f"294: SUBS {page} {n}"
    prefix = "" if page == "index.html" else page[4:-5] + "-"
    h = open(f"{M}/m/{prefix}{n}.html", encoding="utf-8").read()
    assert all("ref=" + x in h for x in want) and not any("ref=" + x in h for x in gone), f"294: m/{prefix}{n}.html links"
d = {m["n"]: m for m in val(f"{M}/index.html", "const DATA=")}
assert d[36].get("upcoming") and cks(d[36]) == ["36p"] and cks(d[35]) == ["35", "35p"], "294: main videos kept"
print("294_commerce_1206_agendas OK")
PY
