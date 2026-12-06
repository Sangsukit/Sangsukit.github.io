set -e
# "ฟังสรุปนี้" voices for Military main 32 (summary live in bundle 71, item 270) and Energy main 52 (easy-read from approved
# minutes, item 275). New recordings, Nook eleven_v4, one take per part; the closing part reuses an earlier closing take.
F=${ITEM_FILES:-/mnt/project-files/archive/bundle/items/308_audio_mil32_energy52_files}
python3 - "$F" <<'PY'
import json, os, shutil, sys
F = sys.argv[1]
roots = {'A69': os.environ.get('A69', ''), 'HUB': os.environ['HUB']}
for it in json.load(open(os.path.join(F, 'entries.json'), encoding='utf-8')):
    site = os.path.join(roots[it['root']], it['site'])
    adir = os.path.join(site, 'audio'); os.makedirs(adir, exist_ok=True)
    idx = os.path.join(adir, 'index.json')
    try: d = json.load(open(idx, encoding='utf-8'))
    except FileNotFoundError: d = {}
    if it.get('remove'):
        e = d.pop(it['key'], None)
        if e:
            p = os.path.join(site, e['f'])
            if os.path.exists(p): os.remove(p)
            print('audio entry removed:', it['site'], it['key'], e['f'])
        else:
            print('audio entry already gone:', it['site'], it['key'])
        json.dump(d, open(idx, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        continue
    old = d.get(it['key'], {}).get('f')
    shutil.copy(os.path.join(F, os.path.basename(it['entry']['f'])), adir)
    if old and old != it['entry']['f'] and os.path.exists(os.path.join(site, old)):
        os.remove(os.path.join(site, old)); print('removed old', old)
    d[it['key']] = it['entry']
    json.dump(d, open(idx, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print('audio entry set:', it['site'], it['key'], it['entry']['f'])
PY
