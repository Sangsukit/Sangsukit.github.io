#!/usr/bin/env bash
# Bundle item 299_foreign_sdg32_video_off (thread "Videos: Foreign Affairs committee meetings", 6 Dec 2569)
# SDG subcommittee meeting 32/2569 (Wed 9 Dec 2569) is marked CANCELLED on the Senate list (reported by the auto-update thread, 6 Dec).
# Takes its PRE video (item 258, live in bundle 68) off parliamentx.com/foreign/2569/sub-sdg.html, same way as item 252 (hospfin 12):
#   - "media" field of meeting 32|2026-12-09 in the DATA line of sub-sdg.html and in sub-sdg.json
#   - CAPS track "sdg-32p"
#   - VSHARE "32", share page s/v-sdg-32-pre.html and its card image img/v/sdg-32-pre-*.jpg (video_share.py drops them)
#   - poster img/poster-sub-sdg-32pre.jpg, captions media/sub-sdg-v32pre.th.vtt, local mp4 if still there
# The meeting page m/sdg-32.html is rebuilt from DATA by run_bundle's seo.py step, which drops its video link.
# Card text (cancelled) is item 282 (Social/Health/Transport/Foreign site thread); this item touches only the video fields, so it
# works before or after 282. Leaves meetings 30 and 31 and every other page alone. Idempotent; no git, no network. Needs $HUB $BUILD.
# The hosted copy video-2/foreign/2569/media/sub-sdg-v32pre.mp4 is no longer referenced; the bundle thread removes it from video-2.
set -euo pipefail
: "${HUB:?HUB not set}"; BUILD=${BUILD:-/mnt/project-files/archive/build}
L="$HUB/foreign/2569"
test -f "$L/sub-sdg.html" -a -f "$L/sub-sdg.json" || { echo "299: $L sub-sdg pages missing" >&2; exit 1; }
python3 - "$L" <<'PY'
import json, os, sys
L = sys.argv[1]; K = '32|2026-12-09'; CK = 'sdg-32p'
CMP = dict(ensure_ascii=False, separators=(',', ':'))
ser = lambda a: json.dumps(a, **CMP).replace('</', '<\\/')
changed = []
def jline(lines, prefix, dump):
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    assert len(idx) == 1, f'{prefix} line not found once'
    line = lines[idx[0]]; body = line[len(prefix):]; tail = body[len(body.rstrip().rstrip(';')):]
    val = json.loads(body[:len(body) - len(tail)])
    assert prefix + dump(val) + tail == line, f'{prefix} line does not round-trip; not touching it'
    return idx[0], val, tail
def strip(m):
    md = m.get('media') or {}
    if 'sub-sdg-v32pre' not in json.dumps(md):
        return False
    vids = [v for v in (md.get('videos') or []) if 'sub-sdg-v32pre' not in v.get('src', '')]
    if vids:
        md['videos'] = vids; md['video'] = vids[0]
    else:
        del m['media']
    return True
p = os.path.join(L, 'sub-sdg.html'); t = open(p, encoding='utf-8').read(); lines = t.split('\n')
i, arr, tail = jline(lines, 'const DATA=', ser)
row = [m for m in arr if f"{m['n']}|{m['date']}" == K]
assert len(row) == 1, f'sub-sdg.html: meeting {K} not on the page once'
if strip(row[0]): lines[i] = 'const DATA=' + ser(arr) + tail
i, caps, tail = jline(lines, 'const CAPS=', lambda a: json.dumps(a, ensure_ascii=False))
if caps.pop(CK, None) is not None: lines[i] = 'const CAPS=' + json.dumps(caps, ensure_ascii=False) + tail
t2 = '\n'.join(lines)
if t2 != t: open(p, 'w', encoding='utf-8').write(t2); changed.append('sub-sdg.html')
p = os.path.join(L, 'sub-sdg.json'); raw = open(p, encoding='utf-8').read(); ms = json.loads(raw)
assert json.dumps(ms, ensure_ascii=False, indent=1) == raw, 'sub-sdg.json does not round-trip; not touching it'
row = [m for m in ms if f"{m['n']}|{m['date']}" == K]
assert len(row) == 1, f'sub-sdg.json: meeting {K} missing'
if strip(row[0]): open(p, 'w', encoding='utf-8').write(json.dumps(ms, ensure_ascii=False, indent=1)); changed.append('sub-sdg.json')
print('299: changed', ', '.join(changed) or 'none (already applied)')
PY
rm -f -- "$L/img/poster-sub-sdg-32pre.jpg" "$L/media/sub-sdg-v32pre.th.vtt" "$L/media/sub-sdg-v32pre.mp4"
CARD_BIG=1 python3 "$BUILD/video_share.py" "$L" https://parliamentx.com/foreign/2569 2569
python3 "$BUILD/no_video_dl.py" "$L/s"
python3 "$BUILD/no_video_dl.py" --check "$L"
test ! -e "$L/s/v-sdg-32-pre.html" || { echo "299: share page still there" >&2; exit 1; }
test -f "$L/s/v-sdg-31-pre.html" -a -f "$L/s/v-sdg-30-pre.html" || { echo "299: meeting 30/31 share page missing" >&2; exit 1; }
test ! -e "$L/img/poster-sub-sdg-32pre.jpg" || { echo "299: poster still there" >&2; exit 1; }
! ls "$L"/img/v/sdg-32-pre-*.jpg >/dev/null 2>&1 || { echo "299: card image still there" >&2; exit 1; }
python3 - "$L" <<'PY'
import sys
L = sys.argv[1]
for f in ('sub-sdg.html', 'sub-sdg.json'):
    t = open(f'{L}/{f}', encoding='utf-8').read()
    assert 'sub-sdg-v32pre' not in t and 'sdg-32p' not in t, f'{f}: sdg 32 video still referenced'
    assert 'sub-sdg-v31pre.mp4' in t and 'sub-sdg-v30pre.mp4' in t, f'{f}: meeting 30/31 video lost'
t = open(f'{L}/sub-sdg.html', encoding='utf-8').read()
vs = [l for l in t.split('\n') if l.startswith('const VSHARE=')]
assert vs and '"32":' not in vs[0] and '"31":' in vs[0] and '"30":' in vs[0], 'VSHARE not as expected'
print('299_foreign_sdg32_video_off OK')
PY
