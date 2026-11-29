#!/usr/bin/env bash
# Bundle item 229 agri41_live22_net11_12 (Agriculture archive thread, 29 Nov 2569; asked by "Site: Update automatically three times a day")
# agriculture/2569 catch-up after the 25-29 Nov pause:
#   main committee 41/2569  Mon 30 Nov 2569 15.00, CA 331 (notice ว๑๐๖๙, ref 11274532): new upcoming card (agenda 5 = appointing subcommittees)
#   livestock subcommittee 22  Wed 2 Dec 2569: new date-only card (no documents yet); meeting 21 (25 Nov) no longer shown as upcoming
#   water subcommittee 20/21 (18/24 Nov): no longer shown as upcoming; stale up-next line removed
#   network subcommittee 11 (21 Oct) + 12 (4 Nov): easy-read summaries from the Senate news sheet (ref 11279406 / 11279412)
# Surgical, like items 160 and 207 (live "media" of existing meetings is kept): copies the share pages, card images, QR codes and calendar files for those meetings; upserts only
# those records into DATA + SHARE_V (+ EZ.cal and TL where listed) of index.html / sub-livestock.html / sub-water.html /
# sub-network.html and into meetings.json / sub-*.json; upserts the same meetings into SUBS on index.html; sets UPDATED;
# adds new English lines to i18n-en.json. Nothing else on the pages changes. Idempotent; no git, no network. Needs $HUB.
set -euo pipefail
: "${HUB:?HUB not set}"
F="${ITEM_FILES:-/mnt/project-files/archive/bundle/items/229_agri41_live22_net11_12_files}"
L="$HUB/agriculture/2569"
for p in index.html sub-livestock.html sub-water.html sub-network.html meetings.json sub-livestock.json sub-water.json sub-network.json i18n-en.json; do
  test -f "$L/$p" || { echo "229: $L/$p missing" >&2; exit 1; }
done
test -f "$F/patch.json" || { echo "229: $F/patch.json missing" >&2; exit 1; }
( cd "$F" && find s img cal cal-sub -type f ) | while read -r p; do
  mkdir -p "$(dirname "$L/$p")"
  cmp -s "$F/$p" "$L/$p" || cp -f "$F/$p" "$L/$p"
done
python3 - "$L" "$F" <<'PY'
import json, os, re, sys
L, F = sys.argv[1], sys.argv[2]
P = json.load(open(os.path.join(F, "patch.json"), encoding="utf-8"))
dump = lambda o: json.dumps(o, ensure_ascii=False, separators=(",", ":"))
key = lambda x: (x.get("date", ""), x.get("n", 0))

def put(lst, e):
    lst = [x for x in lst if not (x.get("n") == e["n"] and x.get("date") == e["date"])]
    lst.append(e); lst.sort(key=key, reverse=True); return lst

def put_rec(lst, e):
    # keeps the live "media" field of a meeting that is already on the page (its videos are hosted at /video-N/)
    old = [x for x in lst if x.get("n") == e["n"] and x.get("date") == e["date"]]
    if old and "media" in old[0]:
        e = dict(e, media=old[0]["media"])
    return put(lst, e)

def sub_line(h, name, fn, pat=None):
    m = re.search(pat or (r"^const %s=(.*);$" % name), h, re.M)
    if not m: raise SystemExit(f"229: {name} not found")
    return h[:m.start(1)] + fn(m.group(1)) + h[m.end(1):]

def share(h, sv):
    def f(s):
        S = json.loads(s)
        if all(S.get(n) == v for n, v in sv.items()): return s
        S.update(sv)
        S = dict(sorted(S.items(), key=lambda kv: -int(kv[0])))
        return json.dumps(S, ensure_ascii=False)
    return sub_line(h, "SHARE_V", f, r"SHARE_V=(\{[^}]*\})")

def ezcal(h, cal):
    def f(s):
        E = json.loads(s)
        if (E.get("cal") or {}) == cal: return s
        E["cal"] = cal
        return json.dumps(E, ensure_ascii=False)
    return sub_line(h, "EZ", f)

def subs(h):
    def f(s):
        S = json.loads(s); ch = False
        for e in S:
            p = P["subs"].get(e.get("key"))
            if not p: continue
            ms = e.get("meetings") or []
            for m in p["meetings"]:
                ms2 = put(ms, m)
                if ms2 != ms: ms, ch = ms2, True
            e["meetings"] = ms
            if (e.get("fetched") or "") < p["fetched"]: e["fetched"] = p["fetched"]; ch = True
        return json.dumps(S, ensure_ascii=False) if ch else s
    return sub_line(h, "SUBS", f)

for fn, pg in P["pages"].items():
    hp = os.path.join(L, fn); h = open(hp, encoding="utf-8").read(); h0 = h
    def fd(s):
        D = json.loads(s); D0 = list(D)
        for r in pg["records"]: D = put_rec(D, r)
        return dump(D) if D != D0 else s
    h = sub_line(h, "DATA", fd)
    h = share(h, pg["share_v"])
    if "cal" in pg: h = ezcal(h, pg["cal"])
    if "tl" in pg:
        h = sub_line(h, "TL", lambda s: s if json.loads(s) == pg["tl"] else json.dumps(pg["tl"], ensure_ascii=False), r"^const TL=(\[.*\]);$")
    if fn == "index.html": h = subs(h)
    if h != h0:
        h = re.sub(r'^const UPDATED="[0-9-]+";$', 'const UPDATED="%s";' % P["updated"], h, count=1, flags=re.M)
        open(hp, "w", encoding="utf-8").write(h)
    jp = os.path.join(L, pg["json"]); raw = open(jp, encoding="utf-8").read()
    J = json.loads(raw); J0 = list(J)
    for r in pg["json_records"]: J = put_rec(J, r)
    if J != J0:
        ind = 1 if raw.lstrip().startswith("[\n") else None
        open(jp, "w", encoding="utf-8").write(json.dumps(J, ensure_ascii=False, indent=ind) + ("\n" if raw.endswith("\n") else ""))

ip = os.path.join(L, "i18n-en.json")
raw = open(ip, encoding="utf-8").read(); cur = json.loads(raw)
new = {k: v for k, v in json.load(open(os.path.join(F, "i18n_add.json"), encoding="utf-8")).items() if k not in cur}
if new:
    cur.update(new)
    kw = dict(indent=0) if raw.count("\n") > 2 else dict(separators=(",", ":"))
    open(ip, "w", encoding="utf-8").write(json.dumps(cur, ensure_ascii=False, sort_keys=True, **kw) + ("\n" if raw.endswith("\n") else ""))
print("229_agri41_live22_net11_12: main 41 + livestock 22 cards, water/livestock past meetings, network 11/12 summaries applied")
PY
