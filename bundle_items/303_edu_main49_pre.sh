#!/usr/bin/env bash
# Bundle item 303_edu_main49_pre (thread "Videos: Education committee meetings", 6 Dec 2569). Renumber freely.
# Adds 1 Education PRE video to parliamentx.com/education/2569 (1080x1920, Thai voice + English subtitles burned in, one version):
#   main 49 pre (Wed 9 Dec 2569, 10.30, online via Zoom only; notice ว๑๒๒๖ ref 11315807).
# APPLY AFTER site item 300 (it adds the main 49 upcoming card, key 49|2026-12-09). Stops if the row is missing.
# Surgical: copies mp4/vtt/poster, replaces only "media" of that meeting (DATA line + page json; live videos at the same
# meeting, e.g. 47 pre, are kept exactly as live), adds CAPS tracks, remakes video share pages (CARD_BIG=1) + no_video_dl,
# refreshes the home newest-4 video list and the Education 2569 snapshot "v", then moves the mp4s to the video repos.
# Payload: 303_edu_main49_pre_files/media/ next to this script. Idempotent; no git, no network. Needs $HUB ($BUILD optional).
set -euo pipefail
: "${HUB:?HUB not set}"; BUILD=${BUILD:-/mnt/project-files/archive/build}
SRC=$(cd "$(dirname "$0")" && pwd)/303_edu_main49_pre_files/media
[ -d "$SRC" ] || SRC=/mnt/project-files/archive/bundle/items/303_edu_main49_pre_files/media
L="$HUB/education/2569"
for p in index.html sub-learning.html sub-vocational.html sub-higher.html meetings.json; do test -f "$L/$p" || { echo "303_edu_main49_pre: $L/$p missing" >&2; exit 1; }; done
for v in v49pre:131; do f=${v%%:*}; want=${v##*:}
  test -s "$SRC/$f.mp4" -a -s "$SRC/$f.th.vtt" || { echo "303_edu_main49_pre: $SRC/$f missing" >&2; exit 1; }
  dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$SRC/$f.mp4")
  python3 -c "import sys; sys.exit(0 if abs(float('$dur')-$want)<1.5 else 1)" || { echo "303_edu_main49_pre: $f length $dur, expected ~$want s" >&2; exit 1; }
  wh=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$SRC/$f.mp4"); [ "$wh" = "1080,1920" ] || { echo "303_edu_main49_pre: $f size $wh" >&2; exit 1; }
  head -1 "$SRC/$f.th.vtt" | grep -q '^WEBVTT' || { echo "303_edu_main49_pre: $f vtt header" >&2; exit 1; }
done
mkdir -p "$L/media" "$L/img"
# an mp4 already moved to the video repos (re-run) is not copied back
for f in v49pre.mp4; do if grep -q "/video-[0-9]*/education/2569/media/$f" "$L/meetings.json" "$L"/sub-*.json 2>/dev/null; then continue; fi
  cmp -s "$SRC/$f" "$L/media/$f" || cp -f "$SRC/$f" "$L/media/$f"; cmp -s "$SRC/$f" "$L/media/$f"; done
for f in v49pre.th.vtt; do cmp -s "$SRC/$f" "$L/media/$f" || cp -f "$SRC/$f" "$L/media/$f"; cmp -s "$SRC/$f" "$L/media/$f"; done
for f in poster49pre.jpg; do cmp -s "$SRC/$f" "$L/img/$f" || cp -f "$SRC/$f" "$L/img/$f"; cmp -s "$SRC/$f" "$L/img/$f"; done
python3 - "$HUB" "$SRC" <<'PY'
import json, os, re, sys
HUB, SRC = sys.argv[1:3]; L = os.path.join(HUB, 'education', '2569')
D = json.loads(r"""{
"MEDIA": {
"index.html": {
"49|2026-12-09": {
"video": {
"src": "media/v49pre.mp4",
"poster": "img/poster49pre.jpg",
"vtt": "media/v49pre.th.vtt",
"kind": "pre",
"label": "วิดีโอก่อนการประชุม",
"dur": "2:11",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "49p"
},
"videos": [
{
"src": "media/v49pre.mp4",
"poster": "img/poster49pre.jpg",
"vtt": "media/v49pre.th.vtt",
"kind": "pre",
"label": "วิดีโอก่อนการประชุม",
"dur": "2:11",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "49p"
}
]
}
}
},
"CAPK": {
"index.html": {
"49p": "media/v49pre.th.vtt"
}
},
"JSONS": {
"index.html": "meetings.json",
"sub-learning.html": "sub-learning.json",
"sub-vocational.html": "sub-vocational.json",
"sub-higher.html": "sub-higher.json"
}
}""")
MEDIA, CAPK, JSONS = D['MEDIA'], D['CAPK'], D['JSONS']
CMP = dict(ensure_ascii=False, separators=(',', ':'))
ser = lambda a: json.dumps(a, **CMP).replace('</', '<\\/')
changed = []

def put(path, text):
    old = open(path, encoding='utf-8').read()
    if old != text:
        open(path, 'w', encoding='utf-8').write(text); changed.append(os.path.relpath(path, HUB))

def sized(md, cur):
    md = json.loads(json.dumps(md)); have = {v['ck']: v for v in ((cur or {}).get('videos') or [])}
    for v in md['videos']:
        h = have.get(v['ck'])
        if v.get('size'):
            pass                                       # live video kept as live
        elif h and h['src'].startswith('/video-') and os.path.basename(h['src']) == os.path.basename(v['src']):
            v['src'], v['size'] = h['src'], h['size']  # re-run after the offload: keep the video-repo link
        else:
            v['size'] = os.path.getsize(os.path.join(L, v['src']))
    md['video'] = md['videos'][0]
    return md

def jline(lines, prefix, dump):
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    assert len(idx) == 1, f'{prefix} line not found once'
    line = lines[idx[0]]; body = line[len(prefix):]; tail = body[len(body.rstrip().rstrip(';')):]
    val = json.loads(body[:len(body) - len(tail)])
    assert prefix + dump(val) + tail == line, f'{prefix} line does not round-trip; not touching it'
    return idx[0], val, tail

def nolink(md):   # compare ignoring src/size (video-repo rewrite) so live videos must otherwise match exactly
    return [{k: x for k, x in v.items() if k not in ('src', 'size')} for v in (md or {}).get('videos') or []]

for page, want in MEDIA.items():
    p = os.path.join(L, page); lines = open(p, encoding='utf-8').read().split('\n')
    i, arr, tail = jline(lines, 'const DATA=', ser)
    keys = {f"{m['n']}|{m['date']}": m for m in arr}
    for k, md in want.items():
        assert k in keys, f'{page}: meeting {k} not on the page (apply item 300 first)'
        cur = keys[k].get('media') or {}
        keep = [v for v in nolink(cur) if v['ck'] not in CAPK[page]]
        assert all(v in nolink(md) for v in keep), f'{page} {k}: live media differs from what this item expects: {cur}'
        keys[k]['media'] = sized(md, cur)
    lines[i] = 'const DATA=' + ser(arr) + tail
    i, caps, tail = jline(lines, 'const CAPS=', lambda a: json.dumps(a, ensure_ascii=False))
    for ck, vtt in CAPK[page].items():
        caps[ck] = open(os.path.join(L, vtt), encoding='utf-8').read()
    lines[i] = 'const CAPS=' + json.dumps(caps, ensure_ascii=False) + tail
    put(p, '\n'.join(lines))
    p = os.path.join(L, JSONS[page]); raw = open(p, encoding='utf-8').read(); ms = json.loads(raw)
    assert json.dumps(ms, ensure_ascii=False, indent=1) == raw, f'{JSONS[page]} does not round-trip; not touching it'
    mk = {f"{m['n']}|{m['date']}": m for m in ms}
    for k, md in want.items():
        assert k in mk, f'{JSONS[page]}: meeting {k} missing'
        mk[k]['media'] = sized(md, mk[k].get('media'))
    put(p, json.dumps(ms, ensure_ascii=False, indent=1))

# home page: newest-4 video list (archive/hub/home.py rules) + Education 2569 snapshot "v" counts
ms = json.load(open(os.path.join(L, 'meetings.json'), encoding='utf-8'))
p = os.path.join(HUB, 'index.html'); t = open(p, encoding='utf-8').read(); dec = json.JSONDecoder()
mark = 'const HH = '
if t.count(mark) == 1:
    i = t.index(mark) + len(mark); hh, _ = dec.raw_decode(t[i:])
    old_s = ser(hh['videos'])
    assert t.count(old_s) == 1, 'home: video list text not found once'
    new = []
    for m in ms:
        for v in (m.get('media') or {}).get('videos') or []:
            new.append(dict(n=m['n'], date=m['date'], year=2569, who='กมธ.การศึกษา การอุดมศึกษา วิทยาศาสตร์ วิจัยและนวัตกรรม', label=v.get('label') or 'วิดีโอสรุป',
                            dur=v.get('dur', ''), poster='education/2569/' + v['poster'] if v.get('poster') else '',
                            headline='' if m.get('pending') else (m.get('headline') or ''), href=f"education/2569/#read-{m['n']}"))
    seen = {(v['href'], v['poster']) for v in hh['videos']}
    vids = hh['videos'] + [v for v in new if (v['href'], v['poster']) not in seen]
    vids.sort(key=lambda v: v['date'], reverse=True)
    t = t.replace(old_s, ser(vids[:4]), 1)
else:
    print('303_edu_main49_pre: home page has no HH list (skipped)')
dm = 'const DATA = '
assert t.count(dm) == 1, 'home: DATA not found once'
j = t.index(dm) + len(dm); hub, _ = dec.raw_decode(t[j:])
nv = {(m['n'], m['date']): len((m.get('media') or {}).get('videos') or []) for m in ms}
for c in hub:
    if c.get('id') != 'education':
        continue
    for y in c.get('years', []):
        if y.get('year') != 2569:
            continue
        for s in y.get('snap') or []:
            w = nv.get((s['n'], s['date']))
            if w is not None and s.get('v') != w:
                a = ser(s); s['v'] = w; b = ser(s)
                assert t.count(a) == 1, f'home: snapshot entry {s["n"]} not found once'
                t = t.replace(a, b, 1)
put(p, t)
print('303_edu_main49_pre: changed', len(changed), 'text files:', ', '.join(changed) or 'none (already applied)')
PY
CARD_BIG=1 python3 "$BUILD/video_share.py" "$L" https://parliamentx.com/education/2569 2569
python3 "$BUILD/no_video_dl.py" "$L/s"
python3 "$BUILD/no_video_dl.py" --check "$L"
for f in v-49-pre; do test -f "$L/s/$f.html" || { echo "303_edu_main49_pre: share page s/$f.html missing" >&2; exit 1; }; done
VR=/mnt/project-files/archive/video_repos
if [ "${I97_TEST_NO_OFFLOAD:-}" = 1 ]; then echo "303_edu_main49_pre: offload skipped (sandbox test only)"
else
  test -f $VR/ACTIVE || { echo "303_edu_main49_pre: video repos not active; refusing to leave videos on the main site" >&2; exit 1; }
  grep -qxF '*.mp4' $HUB/.gitignore 2>/dev/null || { echo "303_edu_main49_pre: $HUB/.gitignore has no *.mp4 line" >&2; exit 1; }
  python3 "$BUILD/video_offload.py" "$HUB" --report $VR/OFFLOAD_303_edu_main49_pre.md
  python3 /mnt/project-files/archive/check/video_host_check.py "$HUB"
  if find "$L" -name '*.mp4' | grep -q .; then echo "303_edu_main49_pre: mp4 still on the main site after offload" >&2; exit 1; fi
fi
echo "303_edu_main49_pre OK"
