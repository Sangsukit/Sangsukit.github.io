#!/usr/bin/env bash
# Bundle item 250_env_land1_2_minutes (thread "Site: Add more committees and subcommittees", 30 Nov 2569; asked by
# "Site: Update automatically three times a day", 12:47 Bangkok check 30 Nov). Environment land subcommittee: adds the
# minutes links of meeting 1 (7 Oct 2569, ref 11284232) and meeting 2 (21 Oct 2569, ref 11284238), both Rpublic = 1.
# Links only: every other field of the two cards stays as it is live; the Environment main page SUBS tab line follows.
# ONE SELF-CONTAINED FILE (payload embedded, sha256-checked). Made on top of live main ec757c31. Idempotent; no git, no network.
# Needs $HUB.
set -euo pipefail
: "${HUB:?HUB not set}"
SRC=$(mktemp -d); trap 'rm -rf "$SRC"' EXIT
sed -n '/^__PAYLOAD_BELOW__$/,$p' "$0" | tail -n +2 | base64 -d > "$SRC/p.tgz"
echo "b572c01370fbb02c4f65318202a9c2cbfea771e58fc073a78ec25cbc45d3ecb4  $SRC/p.tgz" | sha256sum -c --quiet - || { echo "250: embedded payload damaged (file cut short?)" >&2; exit 1; }
tar -xzf "$SRC/p.tgz" -C "$SRC" && rm "$SRC/p.tgz"
test -f "$SRC/payload.json" || { echo "250: payload missing" >&2; exit 1; }
for p in environment/2569/sub-land.html environment/2569/index.html; do
  test -f "$HUB/$p" || { echo "250: $HUB/$p missing" >&2; exit 1; }
done
python3 - "$HUB" "$SRC" <<'PY'
import hashlib, json, os, re, shutil, sys
HUB, SRC = sys.argv[1:3]
P = json.load(open(os.path.join(SRC, "payload.json"), encoding="utf-8"))
FIELDS = ("time", "chair", "chair_key", "chair_role", "agenda_only", "headline", "summary", "items", "tags", "places", "pending",
          "room", "map", "docs", "upcoming")
CMP = dict(ensure_ascii=False, separators=(",", ":"))
ser = lambda a: json.dumps(a, **CMP).replace("</", "<\\/")
dflt = lambda v: json.dumps(v, ensure_ascii=False)
key = lambda m: f"{m['n']}|{m['date']}"
changed = []

def put(path, text):
    old = open(path, encoding="utf-8").read()
    if old != text:
        open(path, "w", encoding="utf-8").write(text); changed.append(os.path.relpath(path, HUB))

def merge(m, new):
    for k in FIELDS:
        if k in new: m[k] = new[k]
        else: m.pop(k, None)

def one(lines, prefix, page):
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    assert len(idx) == 1, f"{page}: {prefix} line not found once"
    return idx[0]

def jline(lines, i, prefix, page, dumps):
    """parse a `const X=<json>;` line, check it round-trips with `dumps`, return (value, rebuild)"""
    line = lines[i]; body = line[len(prefix):]; tail = body[len(body.rstrip().rstrip(";")):]
    v = json.loads(body[:len(body) - len(tail)])
    assert prefix + dumps(v) + tail == line, f"{page}: {prefix} does not round-trip; not touching it"
    return v, (lambda nv: prefix + dumps(nv) + tail)

def apply_list(arr, spec, which, label):
    """set / add / delete meetings in a meeting list (DATA line or page json); returns the new list"""
    by = {key(m): m for m in arr}
    for k, new in spec["set"].items():
        assert k in by, f"{label}: meeting {k} not on the page"
        merge(by[k], new)
    arr = [m for m in arr if key(m) not in spec["delete"]]
    for k, a in spec["add"].items():
        if any(key(m) == k for m in arr):
            continue
        order = a["order"] if which == "data" else a["json_order"]
        prev = order[:order.index(k)]
        pos = 0
        for i, m in enumerate(arr):
            if key(m) in prev: pos = i + 1
        arr.insert(pos, a["data"] if which == "data" else a["json"])
    return arr

for page, spec in P["pages"].items():
    for k, a in spec["add"].items():
        a["order"] = spec["order"]
    p = os.path.join(HUB, page); lines = open(p, encoding="utf-8").read().split("\n")
    i = one(lines, "const DATA=", page); arr, mk = jline(lines, i, "const DATA=", page, ser)
    lines[i] = mk(apply_list(arr, spec, "data", page))
    if spec["tl"]:     # timeline: replace (or drop) the events of these meetings
        i = one(lines, "const TL=", page); tl, mk = jline(lines, i, "const TL=", page, dflt)
        for n, ev in spec["tl"].items():
            tl = [e for e in tl if str(e[6]) != n] + ev
        lines[i] = mk(sorted(tl, key=lambda e: e[0]))
    if spec["cal"]:    # calendar links of these meetings (None = meeting removed)
        i = one(lines, "const EZ=", page); ez, mk = jline(lines, i, "const EZ=", page, dflt)
        for n, cal in spec["cal"].items():
            if cal is None: ez["cal"].pop(n, None)
            else: ez["cal"][n] = cal
        ez["cal"] = dict(sorted(ez["cal"].items(), key=lambda kv: -int(kv[0]))) if all(x.isdigit() for x in ez["cal"]) else ez["cal"]
        lines[i] = mk(ez)
    if spec["sharev"]:  # share-card hashes (None = meeting removed); SHARE_V is kept newest first
        i = one(lines, "const SHARE_P=", page); l = lines[i]
        mt = re.search(r"SHARE_V=(\{.*?\}),SHARE_QR=", l); sv = json.loads(mt.group(1))
        assert dflt(sv) == mt.group(1), f"{page}: SHARE_V does not round-trip"
        for n, h in spec["sharev"].items():
            if h is None: sv.pop(n, None)
            else: sv[n] = h
        sv = dict(sorted(sv.items(), key=lambda kv: -int(kv[0])))
        lines[i] = l[:mt.start(1)] + dflt(sv) + l[mt.end(1):]
    i = one(lines, "const UPDATED=", page)
    if lines[i] < spec["updated"]:
        lines[i] = spec["updated"]
    put(p, "\n".join(lines))
    # the page's meeting list json (indent=1, no final newline, as csite writes it)
    jp = os.path.join(os.path.dirname(p), spec["json"]); raw = open(jp, encoding="utf-8").read(); ms = json.loads(raw)
    assert json.dumps(ms, ensure_ascii=False, indent=1) == raw, f"{spec['json']} does not round-trip; not touching it"
    put(jp, json.dumps(apply_list(ms, spec, "json", jp), ensure_ascii=False, indent=1))

# main pages: subcommittee tab data, whole line from the fresh build; refuse if live changed since the payload was made
for page, (base, line) in P["subs"].items():
    p = os.path.join(HUB, page); lines = open(p, encoding="utf-8").read().split("\n")
    i = one(lines, "const SUBS=", page)
    if lines[i] != line:
        assert hashlib.sha256(lines[i].encode()).hexdigest() == base, f"{page}: SUBS line changed since live main ec757c31; not touching it"
        lines[i] = line
    i = one(lines, "const UPDATED=", page)
    if lines[i] < 'const UPDATED="2026-11-30";':
        lines[i] = 'const UPDATED="2026-11-30";'
    put(p, "\n".join(lines))

for rel in P["files"]:
    s, d = os.path.join(SRC, rel), os.path.join(HUB, rel)
    os.makedirs(os.path.dirname(d), exist_ok=True)
    if not (os.path.exists(d) and open(s, "rb").read() == open(d, "rb").read()):
        shutil.copyfile(s, d); changed.append(rel)
for rel in P["delete"]:
    d = os.path.join(HUB, rel)
    if os.path.exists(d):
        os.remove(d); changed.append("-" + rel)

for rel, add in P["i18n"].items():
    p = os.path.join(HUB, rel); raw = open(p, encoding="utf-8").read(); d = json.loads(raw)
    assert json.dumps(d, **CMP) == raw, f"{rel} format changed; not touching it"
    for k, v in add.items():
        d.setdefault(k, v)
    put(p, json.dumps(d, **CMP))
print("250_env_land1_2_minutes: changed", len(changed), "files:", ", ".join(changed[:14]) + (" ..." if len(changed) > 14 else "") if changed else "none (already applied)")

# self-check
for page, spec in P["pages"].items():
    p = os.path.join(HUB, page); d = os.path.dirname(p); t = open(p, encoding="utf-8").read().replace("<\\/", "</")
    data = {key(m): m for m in json.loads([l for l in t.split("\n") if l.startswith("const DATA=")][0][len("const DATA="):].rstrip(";"))}
    ms = {key(m): m for m in json.load(open(os.path.join(d, spec["json"]), encoding="utf-8"))}
    for k, new in spec["set"].items():
        for src in (data, ms):
            assert all(src[k].get(f) == new.get(f) for f in FIELDS), f"{page}: {k} not updated"
    for k, a in spec["add"].items():
        assert k in data and k in ms and data[k].get("headline") == a["data"].get("headline") and data[k].get("cancelled") == a["data"].get("cancelled"), f"{page}: {k} not added"
    for k in spec["delete"]:
        assert k not in data and k not in ms, f"{page}: {k} still there"
    for n, h in spec["sharev"].items():
        sp = os.path.join(d, "s", f"{spec['prefix']}{n}.html")
        if h:
            assert f"img/s/{spec['prefix']}{n}-{h}.jpg" in open(sp, encoding="utf-8").read(), f"{sp}: new card not linked"
            assert os.path.getsize(os.path.join(d, "img", "s", f"{spec['prefix']}{n}-{h}.jpg")) > 5000, f"{n}: card missing"
            assert f'"{n}": "{h}"' in t, f"{page}: SHARE_V {n}"
        else:
            assert not os.path.exists(sp) and f'"{n}": "' not in re.search(r"SHARE_V=\{.*?\}", t).group(0), f"{page}: {n} share left"
    for n, ev in spec["tl"].items():
        tl = json.loads([l for l in t.split("\n") if l.startswith("const TL=")][0][len("const TL="):].rstrip(";"))
        assert [e for e in tl if str(e[6]) == n] == ev, f"{page}: TL {n}"
ld = lambda p: {key(x): x for x in json.load(open(os.path.join(HUB, p), encoding="utf-8"))}
l = ld("environment/2569/sub-land.json")
assert "ref=11284232" in json.dumps(l["1|2026-10-07"]["docs"]) and "ref=11284238" in json.dumps(l["2|2026-10-21"]["docs"]), "land 1/2 minutes"
for page, (base, line) in P["subs"].items():
    assert line in open(os.path.join(HUB, page), encoding="utf-8").read().split("\n"), f"{page}: SUBS"
NONPUB = set(["10882391", "6381724", "6431153", "6499462", "6531548", "6572452", "6618211", "6647040", "6757718", "6826852", "6856686", "6866443", "6899619", "6926836", "6951116", "7048816", "7048886", "7134677", "7431646", "7431651", "7534839", "8185592", "8275964", "8275967", "8275969", "8275971", "8275973", "8275974", "8275975", "8275977", "8314030", "8718677", "9035908", "9035928", "9239286", "9354091", "9448630", "9548010", "9748843"])
for rel in [p for p in P["pages"]] + [os.path.join(os.path.dirname(p), s["json"]) for p, s in P["pages"].items()] + list(P["subs"]):
    bad = set(re.findall(r"ref=(\d+)", open(os.path.join(HUB, rel), encoding="utf-8").read())) & NONPUB
    assert not bad, f"{rel}: links a document that is not public (Rpublic 2): {sorted(bad)}"
print("250_env_land1_2_minutes OK")
PY
exit 0
__PAYLOAD_BELOW__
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
/hr/fz3+v0OALk4AkAEA
