#!/usr/bin/env bash
# Bundle item 261_edu_post_1130 (thread "Videos: Education committee meetings", 1 Dec 2569). Renumber freely.
# Adds 3 Education POST videos to parliamentx.com/education/2569 (1080x1920, Thai voice + English subtitles burned in, one version):
#   main 47 post (Wed 25 Nov 2569), vocational sub 35 post (Wed 25 Nov), higher-education sub 41 post (Mon 23 Nov).
# APPLY AFTER site item 260_edu_summaries_1130 (it adds the three summaries). Stops if a row is missing.
# Live pre videos at the same meetings (47 pre, vocational 35 pre, higher 41 pre) are kept as live; post goes first.
# Surgical: copies mp4/vtt/poster, replaces only "media" of that meeting (DATA line + page json; live videos at the same
# meeting, e.g. 47 pre, are kept exactly as live), adds CAPS tracks, remakes video share pages (CARD_BIG=1) + no_video_dl,
# refreshes the home newest-4 video list and the Education 2569 snapshot "v", then moves the mp4s to the video repos.
# Payload: 261_edu_post_1130_files/media/ next to this script. Idempotent; no git, no network. Needs $HUB ($BUILD optional).
set -euo pipefail
: "${HUB:?HUB not set}"; BUILD=${BUILD:-/mnt/project-files/archive/build}
SRC=$(cd "$(dirname "$0")" && pwd)/261_edu_post_1130_files/media
[ -d "$SRC" ] || SRC=/mnt/project-files/archive/bundle/items/261_edu_post_1130_files/media
L="$HUB/education/2569"
for p in index.html sub-learning.html sub-vocational.html sub-higher.html meetings.json; do test -f "$L/$p" || { echo "261_edu_post_1130: $L/$p missing" >&2; exit 1; }; done
for v in v47:186 sub-vocational-v35:90 sub-higher-v41:179; do f=${v%%:*}; want=${v##*:}
  test -s "$SRC/$f.mp4" -a -s "$SRC/$f.th.vtt" || { echo "261_edu_post_1130: $SRC/$f missing" >&2; exit 1; }
  dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$SRC/$f.mp4")
  python3 -c "import sys; sys.exit(0 if abs(float('$dur')-$want)<1.5 else 1)" || { echo "261_edu_post_1130: $f length $dur, expected ~$want s" >&2; exit 1; }
  wh=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$SRC/$f.mp4"); [ "$wh" = "1080,1920" ] || { echo "261_edu_post_1130: $f size $wh" >&2; exit 1; }
  head -1 "$SRC/$f.th.vtt" | grep -q '^WEBVTT' || { echo "261_edu_post_1130: $f vtt header" >&2; exit 1; }
done
mkdir -p "$L/media" "$L/img"
# an mp4 already moved to the video repos (re-run) is not copied back
for f in v47.mp4 sub-vocational-v35.mp4 sub-higher-v41.mp4; do if grep -q "/video-[0-9]*/education/2569/media/$f" "$L/meetings.json" "$L"/sub-*.json 2>/dev/null; then continue; fi
  cmp -s "$SRC/$f" "$L/media/$f" || cp -f "$SRC/$f" "$L/media/$f"; cmp -s "$SRC/$f" "$L/media/$f"; done
for f in v47.th.vtt sub-vocational-v35.th.vtt sub-higher-v41.th.vtt; do cmp -s "$SRC/$f" "$L/media/$f" || cp -f "$SRC/$f" "$L/media/$f"; cmp -s "$SRC/$f" "$L/media/$f"; done
for f in poster47.jpg poster-sub-vocational-35.jpg poster-sub-higher-41.jpg; do cmp -s "$SRC/$f" "$L/img/$f" || cp -f "$SRC/$f" "$L/img/$f"; cmp -s "$SRC/$f" "$L/img/$f"; done
python3 - "$HUB" "$SRC" <<'PY'
import json, os, re, sys
HUB, SRC = sys.argv[1:3]; L = os.path.join(HUB, 'education', '2569')
D = json.loads(r"""{
"MEDIA": {
"index.html": {
"47|2026-11-25": {
"video": {
"src": "media/v47.mp4",
"poster": "img/poster47.jpg",
"vtt": "media/v47.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "3:06",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "47"
},
"videos": [
{
"src": "media/v47.mp4",
"poster": "img/poster47.jpg",
"vtt": "media/v47.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "3:06",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "47"
},
{
"src": "/video-2/education/2569/media/v47pre.mp4",
"poster": "img/poster47pre.jpg",
"vtt": "media/v47pre.th.vtt",
"kind": "pre",
"label": "วิดีโอก่อนการประชุม",
"dur": "2:35",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "47p",
"size": 6158973
}
]
}
},
"sub-vocational.html": {
"35|2026-11-25": {
"video": {
"src": "media/sub-vocational-v35.mp4",
"poster": "img/poster-sub-vocational-35.jpg",
"vtt": "media/sub-vocational-v35.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "1:30",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "vocational-35"
},
"videos": [
{
"src": "media/sub-vocational-v35.mp4",
"poster": "img/poster-sub-vocational-35.jpg",
"vtt": "media/sub-vocational-v35.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "1:30",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "vocational-35"
},
{
"src": "/video-2/education/2569/media/sub-vocational-v35pre.mp4",
"poster": "img/poster-sub-vocational-35pre.jpg",
"vtt": "media/sub-vocational-v35pre.th.vtt",
"kind": "pre",
"label": "วิดีโอก่อนการประชุม",
"dur": "2:06",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "vocational-35p",
"size": 4939835
}
]
}
},
"sub-higher.html": {
"41|2026-11-23": {
"video": {
"src": "media/sub-higher-v41.mp4",
"poster": "img/poster-sub-higher-41.jpg",
"vtt": "media/sub-higher-v41.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "2:59",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "higher-41"
},
"videos": [
{
"src": "media/sub-higher-v41.mp4",
"poster": "img/poster-sub-higher-41.jpg",
"vtt": "media/sub-higher-v41.th.vtt",
"kind": "post",
"label": "วิดีโอสรุปผลการประชุม",
"dur": "2:59",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "higher-41"
},
{
"src": "/video-2/education/2569/media/sub-higher-v41pre.mp4",
"poster": "img/poster-sub-higher-41pre.jpg",
"vtt": "media/sub-higher-v41pre.th.vtt",
"kind": "pre",
"label": "วิดีโอก่อนการประชุม",
"dur": "2:33",
"cc": "เสียงบรรยายภาษาไทย มีคำบรรยายภาษาอังกฤษในวิดีโอ",
"ck": "higher-41p",
"size": 6015619
}
]
}
}
},
"CAPK": {
"index.html": {
"47": "media/v47.th.vtt"
},
"sub-vocational.html": {
"vocational-35": "media/sub-vocational-v35.th.vtt"
},
"sub-higher.html": {
"higher-41": "media/sub-higher-v41.th.vtt"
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
        assert k in keys, f'{page}: meeting {k} not on the page (apply item 260 first)'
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
    print('261_edu_post_1130: home page has no HH list (skipped)')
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
print('261_edu_post_1130: changed', len(changed), 'text files:', ', '.join(changed) or 'none (already applied)')
PY
CARD_BIG=1 python3 "$BUILD/video_share.py" "$L" https://parliamentx.com/education/2569 2569
python3 "$BUILD/no_video_dl.py" "$L/s"
python3 "$BUILD/no_video_dl.py" --check "$L"
for f in v-47 v-vocational-35 v-higher-41; do test -f "$L/s/$f.html" || { echo "261_edu_post_1130: share page s/$f.html missing" >&2; exit 1; }; done
VR=/mnt/project-files/archive/video_repos
if [ "${I97_TEST_NO_OFFLOAD:-}" = 1 ]; then echo "261_edu_post_1130: offload skipped (sandbox test only)"
else
  test -f $VR/ACTIVE || { echo "261_edu_post_1130: video repos not active; refusing to leave videos on the main site" >&2; exit 1; }
  grep -qxF '*.mp4' $HUB/.gitignore 2>/dev/null || { echo "261_edu_post_1130: $HUB/.gitignore has no *.mp4 line" >&2; exit 1; }
  python3 "$BUILD/video_offload.py" "$HUB" --report $VR/OFFLOAD_261_edu_post_1130.md
  python3 /mnt/project-files/archive/check/video_host_check.py "$HUB"
  if find "$L" -name '*.mp4' | grep -q .; then echo "261_edu_post_1130: mp4 still on the main site after offload" >&2; exit 1; fi
fi
echo "261_edu_post_1130 OK"
