#!/usr/bin/env bash
# Bundle item 251_hospfin12_cancelled (thread "Site: Add Transport and Foreign Affairs committees", 30 Nov 2569; asked by
# "Site: Update automatically three times a day", 18:47 Bangkok check 30 Nov). One self-contained file: the payload is embedded below as
# base64 tar.gz (sha256 d01eff817c7b129eb798e37ab8453b245a86aceaa6665d8d284f95ff2ffb99ac). From the fresh Senate list (30 Nov ~11:56 UTC):
#  - Public Health hospital-finance subcommittee 12 (Tue 8 Dec 2569) is CANCELLED (MCancel 1; letter ว1220 ref 11284701, Rpublic 1).
#    The card becomes the standard cancelled card with the Senate's documents; its timeline entry and calendar links go; the old share
#    page s/hospfin-12.html and its card are removed (a full build makes none for a cancelled meeting).
# Video fields are NOT touched here: item 252 (Health video thread) removes the PRE video; runs before or after this item.
# Surgical, same engine as items 219 / 235 / 248: row 12 in sub-hospfin DATA + json and the Health home SUBS list (live media kept for
# item 252), TL / EZ calendar, SHARE_V and UPDATED. Legal check STOP 0 / WARN 0. Idempotent; no git, no network. Needs $HUB.
set -euo pipefail
: "${HUB:?HUB not set}"
rm -rf /tmp/251_hospfin12_cancelled_payload
mkdir -p /tmp/251_hospfin12_cancelled_payload
sed -n '/^__PAYLOAD_BELOW__$/,$p' "$0" | tail -n +2 > /tmp/251_hospfin12_cancelled_payload/p.b64
base64 -d /tmp/251_hospfin12_cancelled_payload/p.b64 > /tmp/251_hospfin12_cancelled_payload/p.tgz
echo "d01eff817c7b129eb798e37ab8453b245a86aceaa6665d8d284f95ff2ffb99ac  /tmp/251_hospfin12_cancelled_payload/p.tgz" | sha256sum -c --quiet - || { echo "251_hospfin12_cancelled: embedded payload damaged" >&2; exit 1; }
tar -xzf /tmp/251_hospfin12_cancelled_payload/p.tgz -C /tmp/251_hospfin12_cancelled_payload
test -f /tmp/251_hospfin12_cancelled_payload/payload.json
python3 - "$HUB" /tmp/251_hospfin12_cancelled_payload <<'PY'
import json, os, re, shutil, sys
HUB, SRC = sys.argv[1:3]
P = json.load(open(os.path.join(SRC, "payload.json"), encoding="utf-8"))
CMP = dict(ensure_ascii=False, separators=(",", ":"))
ser = lambda a: json.dumps(a, **CMP).replace("</", "<\\/")
dft = lambda v: json.dumps(v, ensure_ascii=False)
K = lambda m: f"{m['n']}|{m['date']}"
changed = []

def put(path, text):
    if open(path, encoding="utf-8").read() != text:
        open(path, "w", encoding="utf-8").write(text); changed.append(os.path.relpath(path, HUB))

def one(lines, prefix, page):
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    assert len(idx) == 1, f"{page}: {prefix} line not found once"
    return idx[0]

def jline(lines, prefix, page, dumps):
    i = one(lines, prefix, page); line = lines[i]; body = line[len(prefix):]; tail = body[len(body.rstrip().rstrip(";")):]
    v = json.loads(body[:len(body) - len(tail)])
    assert prefix + dumps(v) + tail == line, f"{page}: {prefix} does not round-trip; not touching it"
    return i, v, (lambda nv: prefix + dumps(nv) + tail)

def put_rows(ms, rows, where):
    """replace (keeping the live media) or insert the meetings; newest first, as csite writes them"""
    have = {K(m): m for m in ms}
    for k, r in rows.items():
        n = int(k.split("|")[0])
        assert not any(m["n"] == n and K(m) != k and not m.get("cancelled") for m in ms), f"{where}: meeting {n} is there with another date"
        new = dict(r)
        if k in have and "media" in have[k]:
            new["media"] = have[k]["media"]
        have[k] = new
    return sorted(have.values(), key=lambda x: (x["date"], x["n"]), reverse=True)

for page, spec in P["pages"].items():
    p = os.path.join(HUB, page); assert os.path.exists(p), f"{page} missing"
    lines = open(p, encoding="utf-8").read().split("\n")
    if spec["rows"]:
        i, arr, mk = jline(lines, "const DATA=", page, ser)
        lines[i] = mk(put_rows(arr, spec["rows"], page))
    if spec["subs"]:
        i, subs, mk = jline(lines, "const SUBS=", page, ser)
        assert {s["key"] for s in subs} >= set(spec["subs"]), f"{page}: SUBS key missing"
        for s in subs:
            if s["key"] in spec["subs"]:
                s["meetings"] = put_rows(s["meetings"], spec["subs"][s["key"]], f"{page} SUBS {s['key']}")
        lines[i] = mk(subs)
    if spec["tl"]:
        i, tl, mk = jline(lines, "const TL=", page, dft)
        ns = {int(n) for n in spec["tl"]}
        lines[i] = mk(sorted([e for e in tl if e[6] not in ns] + [e for ev in spec["tl"].values() for e in ev], key=lambda e: e[0]))
    if spec["cal"]:
        i, ez, mk = jline(lines, "const EZ=", page, dft)
        for n, cal in spec["cal"].items():
            if cal is None:
                ez["cal"].pop(n, None)   # the meeting is past: no calendar links
            else:
                ez["cal"][n] = cal
        lines[i] = mk(ez)
    if spec["sharev"]:
        i = one(lines, "const SHARE_P=", page); l = lines[i]
        for n, h in spec["sharev"].items():
            if re.search(r'"%s": "[0-9a-f]+"' % n, l):
                l = re.sub(r'("%s": ")[0-9a-f]+(")' % n, r"\g<1>%s\g<2>" % h, l)
            else:
                l, c = re.subn(r'SHARE_V=\{', 'SHARE_V={"%s": "%s", ' % (n, h), l, count=1); assert c == 1, f"{page}: SHARE_V not found"
        lines[i] = l
    for n, rels in spec.get("sharedel", {}).items():   # cancelled meeting: no share page (as a full build makes it)
        i = one(lines, "const SHARE_P=", page)
        lines[i] = re.sub(r'"%s": "[0-9a-f]+", ' % n, "", lines[i], count=1)
        assert not re.search(r'"%s": "[0-9a-f]+"' % n, lines[i]), f"{page}: SHARE_V {n} not removed"
        for rel in rels:
            d = os.path.join(HUB, rel)
            if os.path.exists(d):
                os.remove(d); changed.append(rel + " (removed)")
    i = one(lines, "const UPDATED=", page)
    if lines[i] < 'const UPDATED="2026-11-30";':
        lines[i] = 'const UPDATED="2026-11-30";'
    put(p, "\n".join(lines))
    if spec["json"]:
        jp = os.path.join(os.path.dirname(p), spec["json"]); raw = open(jp, encoding="utf-8").read(); ms = json.loads(raw)
        assert json.dumps(ms, ensure_ascii=False, indent=1) == raw, f"{spec['json']} does not round-trip; not touching it"
        put(jp, json.dumps(put_rows(ms, spec["rows"], spec["json"]), ensure_ascii=False, indent=1))

for rel in P["files"]:
    s, d = os.path.join(SRC, rel), os.path.join(HUB, rel)
    os.makedirs(os.path.dirname(d), exist_ok=True)
    if not (os.path.exists(d) and open(s, "rb").read() == open(d, "rb").read()):
        shutil.copyfile(s, d); changed.append(rel)

for rel, add in P["i18n"].items():
    p = os.path.join(HUB, rel); raw = open(p, encoding="utf-8").read(); d = json.loads(raw)
    assert json.dumps(d, **CMP) == raw, f"{rel} format changed; not touching it"
    for k, v in add.items():
        d.setdefault(k, v)
    put(p, json.dumps(d, **CMP))
print("251_hospfin12_cancelled: changed", len(changed), "files:", ", ".join(changed[:14]) + (" ..." if len(changed) > 14 else "") if changed else "none (already applied)")

# self-check: each target meeting is there once with the new text; json equals DATA rows; share pages name their cards
for page, spec in P["pages"].items():
    p = os.path.join(HUB, page); t = open(p, encoding="utf-8").read()
    data = json.loads([l for l in t.split("\n") if l.startswith("const DATA=")][0][len("const DATA="):].rstrip().rstrip(";")) if spec["rows"] else []
    for k, r in spec["rows"].items():
        got = [m for m in data if K(m) == k]
        assert len(got) == 1 and all(got[0].get(f) == r.get(f) for f in ("headline", "summary", "cancelled", "docs")), f"{page}: {k} not right"
    if spec["json"]:
        ms = json.load(open(os.path.join(os.path.dirname(p), spec["json"]), encoding="utf-8"))
        assert ms == data, f"{spec['json']}: differs from the page's DATA"
    for n, h in spec["sharev"].items():
        assert f'"{n}": "{h}"' in t, f"{page}: SHARE_V {n}"
    for n, rels in spec.get("sharedel", {}).items():
        assert all(not os.path.exists(os.path.join(HUB, r)) for r in rels), f"{page}: share page {n} still there"
for rel in P["files"]:
    assert os.path.getsize(os.path.join(HUB, rel)) > 500, rel
    m = re.match(r"(.*)/s/(.+)\.html$", rel)
    if m:
        card = [f for f in P["files"] if f.startswith(f"{m.group(1)}/img/s/{m.group(2)}-")][0]
        assert os.path.basename(card) in open(os.path.join(HUB, rel), encoding="utf-8").read(), f"{rel}: card not linked"
print("251_hospfin12_cancelled OK")
PY
rm -rf /tmp/251_hospfin12_cancelled_payload
exit 0
__PAYLOAD_BELOW__
H4sIAAAAAAAAA+2W33OiOhTH++xfwfCwT0UhIOLOdHYU1NbaVbH1151OJ0IUEMFCUOu9/d83UKSw
2+7Tdu/ObD4PkHNyQsLJ+RLKlbMPhyfUqtXkTvj+nrSFqsiLQAbVxC+T+DOm+vFLOzuLQgwDhvkd
U/2JlCtb+OT60Cw7oe99zBzxBsuS9N7+izVRKO6/wEuA7D//Mcsp8pfv/78lht3CFQrZzwxpM6yF
oIutCqjK9YrtmehQtvDGTXsZNq4SYniR654njsDfJ2OfX0zs5gwD5q3QggHa5R3R4jRtPLEfbpe2
lzkYVgD/AR7InAA4Xnn1M2wcJIDzk2lCjIiHzQW/9vlGPMc/qZ09g3St4zGej20DZfHEHQXxolkL
4234uVLZ2mF5CwPXhhvk4fLKL5PsDBp623aR5u+9WDuDwD88VczU+hJeTLVZTdOc9WqnyWJbPypL
qzHdLR1hr45czZCCVse9/rq4bi9nnNpqmsOmxB8EdNe5suqLsTIbyeZlfxCNGtcqHFsz17bbQ1Ff
14EW+KaMtYdhZ+Kse1ddWV+H1tgIW3I0+Vq7u7XV0URbDRDctSVu83iYQ6Da1/3FDMgCrw16D2PQ
tOa65hyixf7i4lOAlheCABRREXj2lIPn8/eyRbL5q1OFfW3izR/mD7DB3RybI9UQYXC4WcBQcfr4
blKvq1VhrN6a/Ug5PvUNp2Nqx/7jplvXN/zI5qZOt77eBS1+b4d7rgeM/gSB4xTMbDwfTB9hfYRb
UW1q6s5l12g0TL5hVdGQGxzUm/VgsrtdOrXtXuvVOspTr7FG4uWqj6eiN9JbenAlRk3n0D3yw1yq
pBovvKYqbdxnBWdAz0Cui0ySGRxEqJSLS67xJclwQWpEC1yqgDcFx+YDEl9RfqWfKaYomJ/o5YfV
Z0OKMsrq4m0RUQ1lEvouUwUBUf2k8jmph8X2JqnMrB4D398kjpx+8gfNqezj2rzP9aYnT647PrFy
Ae8eRvl+E/0wSbqugnQrqS6Jll60e/5GlL1ZFSI5SZEEBIxF2dmuXl7vPvs8lJJlskuy8Yns4gSx
tqCcTsfik4mfQ+lXIX4DMrr0/H//WFAoFAqFQqFQKBQKhUKhUCgUCoVCoVAolN/ONx4Ytg4AKAAA
