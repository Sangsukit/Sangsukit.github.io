#!/usr/bin/env bash
# Bundle item 282_sdg32_cancelled (thread "Site: Add Transport and Foreign Affairs committees", 6 Dec 2569; asked by
# "Site: Update automatically three times a day"). One self-contained file: the payload is embedded below as base64 tar.gz
# (sha256 02926eaed6b7710a7feb7bd71372f9878d1bd5c9a4dfe660588812f6175e39bd). Foreign Affairs SDG subcommittee 32 (Wed 9 Dec 2569) is marked cancelled (MCancel 1) on the Senate list of
# 6 Dec ~11:57 UTC; documents ว1092 (ref 11284502) and 32.69.pdf, Rpublic 1. The card becomes the standard cancelled card
# (งดประชุม); TL entry and calendar links go; share page s/sdg-32.html and its card are removed (a full build makes none for a
# cancelled meeting). Video fields are left to the Foreign video thread's item 299 (removes m/sdg-32.html and s/v-sdg-32-pre.html).
# Same engine as item 251. Legal check STOP 0 / WARN 0. Idempotent; no git, no network. Needs $HUB.
set -euo pipefail
: "${HUB:?HUB not set}"
rm -rf /tmp/282_sdg32_cancelled_payload
mkdir -p /tmp/282_sdg32_cancelled_payload
sed -n '/^__PAYLOAD_BELOW__$/,$p' "$0" | tail -n +2 > /tmp/282_sdg32_cancelled_payload/p.b64
base64 -d /tmp/282_sdg32_cancelled_payload/p.b64 > /tmp/282_sdg32_cancelled_payload/p.tgz
echo "02926eaed6b7710a7feb7bd71372f9878d1bd5c9a4dfe660588812f6175e39bd  /tmp/282_sdg32_cancelled_payload/p.tgz" | sha256sum -c --quiet - || { echo "282_sdg32_cancelled: embedded payload damaged" >&2; exit 1; }
tar -xzf /tmp/282_sdg32_cancelled_payload/p.tgz -C /tmp/282_sdg32_cancelled_payload
test -f /tmp/282_sdg32_cancelled_payload/payload.json
python3 - "$HUB" /tmp/282_sdg32_cancelled_payload <<'PY'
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
    if lines[i] < 'const UPDATED="2026-12-06";':
        lines[i] = 'const UPDATED="2026-12-06";'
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
print("282_sdg32_cancelled: changed", len(changed), "files:", ", ".join(changed[:14]) + (" ..." if len(changed) > 14 else "") if changed else "none (already applied)")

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
print("282_sdg32_cancelled OK")
PY
rm -rf /tmp/282_sdg32_cancelled_payload
exit 0
__PAYLOAD_BELOW__
H4sIAAAAAAAAA+2WW3OaQBTHffZTMDz0Kdx2gWhnMh2tEuMlaozG2MlkCHfl5rJItM13LxAl2KZ9
S9pO9/cAnMuy69nzZ2W5ypvDp5xKUn5P+fGePwsS5CGQgZT75TS/Qklvv7RKJY6wiijqPab6G2G5
UN26gaqzyyjw32aObINlUfzV/sNT8MP+C7wIYIXi32Y5x/zn+/+1StGhahkR/ZFKnynaDJDhWD4H
JLnOOb5uPLI29tx9mKKzNkkNP3bdk9yBgiQf/PRsYrdkaGrZimwVGZuyI344zJtZulUYFA3BN8AD
mREAw9df/BSdzQ7BycHUVWykHrqU/BILtOz9X/Z28Y40tMrG+AF2NKPIT90xyhZM2xiH0UeOC52I
DVXkOqpn+Ji1Ahbb3KhxpTiu0QoSPxPOCAWPW07fW5+is8vebfwwbfc3Q0EM47h/sXZ20UQCaFy/
rwMlAbK4TeqBurG6eDhdt+EogNDvetqkG/Rco7EcL05DlcGrq9tZI7GH8qTWG6za8+VG38nubXOF
Uce9V+sXqtfrr0PrejG3kFKXNpdrtdlWxDHozvqiYK8H9myIFAddLmvzaOUsrsAWMs3haHejeMnZ
2QdkmGeCAGqixAP6UIOnk/etViR2MZy3ZeAtBHmxW0+ijtiYytjvPnZ2Jo4YfVGDQ3Mbh+ex7s9n
TWVmXHT6jHthKc25vpwC+/OVdG7vxmNtO5amjdb6c6KtWuZg3vLcaxuixJyue+cP8TmEetyV+e2s
JiSnSoJ8O2jvJK910+HvPfMxmiTetR/fDKbRsDuC/JDfiWpodQadB+u4WuJLtfYPd0XPaaqvGa5r
6GllMIqNaikvv2aXvMjHUku1wKQKeFVs9CGY28eyq/5OLcdi+Y1Wflp2MeRYQkVPvN4SRD+FfN6j
Uv+0dvbSOSiHxo6XN2fRkigIvNxR0k75jDl0ftaed6Xo/tAphbPDqpTwy3OoHNeNnybZr+tYtlyq
SwaCZ92evJbieFaRxvC6qYkClNllaD3/sLvio1DNF0ib6ZbnmstKQztCzX/9bE4DjOGz+2/E12x4
9elP/58gEAgEAoFAIBAIBAKBQCAQCAQCgUAgEAh/ju9Yt+VmACgAAA==
