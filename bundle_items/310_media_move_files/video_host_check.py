#!/usr/bin/env python3
"""Video hosting + size guard (thread "Site: Move videos to a separate video site", 13 Nov 2569).

GitHub Pages publishes at most 1 GB per site. Videos live in the video repos (parliamentx.com/video-N/, see
archive/build/video_host.py); run_bundle.sh moves new ones there with archive/build/video_offload.py.

Usage: python3 video_host_check.py <site root laid out like parliamentx.com> [--report FILE]
FAILS (publish refused) when:
  - an .mp4 file is inside the main site (fix: python3 archive/build/video_offload.py <main site repo>);
  - a page links a video with a relative address ("media/v25.mp4") instead of "/video-N/...";
  - a page links a /video-N/ (or https://parliamentx.com/video-N/) file that is not in that video repo clone;
  - the main site is larger than 950 MB, or a video repo is larger than 950 MB.
WARNS when the last video repo passes 800 MB (Sukit should create the next one) or the main site passes 850 MB.
Video repo clones are read from the site root (<root>/video-N, site_check.sh links them) or VIDEO_CLONE_ROOT.
"""
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build"))
import video_host as vh  # noqa: E402
from video_offload import ABS, REL, TEXT_EXT, walk  # noqa: E402

MB = 1024 * 1024
HOSTED_ANY = re.compile(r"""(?:https?://(?:parliamentx\.com|sangsukit\.github\.io)|(?<![\w.-]))/(video-\d+)/((?:[\w.-]+/)*[\w.-]+\.mp4)""")
HOSTED_MEDIA = re.compile(r"""(?:https?://(?:parliamentx\.com|sangsukit\.github\.io)|(?<![\w.-]))/(video-\d+)/([\w-]+/\d{4}/(?:img/(?:s|share|v)/[\w.-]+\.jpg|audio/[\w.-]+\.mp3))""")
OTHER_SITES = ("committee-archive-2569", "public-admin-2567", "public-admin-2568")


def size_of(d):
    t = 0
    for dp, ds, fs in os.walk(d):
        ds[:] = [x for x in ds if x != ".git"]
        for f in fs:
            p = os.path.join(dp, f)
            if not os.path.islink(p):
                t += os.path.getsize(p)
    return t


def media_check(root, main_files, clone, fails, lines):
    """Share cards + listen recordings served from the media repos (build/media_offload.py, 7 Dec 2569). FAILS when:
      - an empty placeholder (img/s|share|v/*.jpg, audio/*.mp3 of 0 bytes) has no hosted copy in a media repo clone;
      - a page still names a placeholder ("../img/s/x.jpg" or the full address without /video-N/);
      - a /video-N/ share card or recording that a page or audio/index.json names is missing from that clone;
      - a page plays recordings with the old line new Audio(rec.f) while its audio/index.json has hosted ("u") entries."""
    import json
    import media_offload as mo
    mrepos = [r["name"] for r in vh.repos() if r.get("media")]
    if not mrepos:
        return
    stubs = set()
    for p in main_files:
        rp = os.path.relpath(p, root).replace(os.sep, "/")
        if mo.MEDIA.match(rp) and os.path.exists(p) and os.path.getsize(p) == 0:   # site_check.sh links every file
            stubs.add(rp)
    hosted_ok = lambda n, path: os.path.isfile(os.path.join(clone(n), path))
    for rp in sorted(stubs):
        if not any(hosted_ok(n, rp) for n in mrepos):
            fails.append(f"empty placeholder {rp} has no copy in a media repo ({', '.join(mrepos)}): the picture/recording is gone")
    seen, uses_u = 0, set()
    for p in main_files:
        if not p.endswith(TEXT_EXT):
            continue
        rel = os.path.relpath(p, root).replace(os.sep, "/")
        s = open(p, encoding="utf-8", errors="replace").read()
        if mo.is_audio_index(rel):
            try:
                idx = json.load(open(p, encoding="utf-8"))
            except Exception:
                continue
            site = os.path.dirname(os.path.dirname(rel))
            for e in idx.values():
                if not isinstance(e, dict) or not e.get("f"):
                    continue
                fp = mo.norm(site, e["f"])
                if e.get("u"):
                    uses_u.add(site)
                    h = vh.split_hosted(e["u"])
                    seen += 1
                    if not h or h[0] not in mrepos or not hosted_ok(h[0], h[1]):
                        fails.append(f"{rel}: recording {e['u']} is not in a media repo clone")
                elif fp in stubs:
                    fails.append(f"{rel}: {e['f']} is an empty placeholder and has no \"u\" (run media_offload.py)")
            continue
        if ".jpg" not in s:
            continue
        for ref in mo.text_refs(s, os.path.dirname(rel)):
            if ref in stubs:
                fails.append(f"{rel}: names the empty placeholder {ref} (run media_offload.py)")
        for m in HOSTED_MEDIA.finditer(s):
            seen += 1
            n, path = m.group(1), m.group(2)
            if n not in mrepos or not hosted_ok(n, path):
                fails.append(f"{rel}: {m.group(0)} is missing from {n}")
    for site in sorted(uses_u):
        for p in main_files:
            rel = os.path.relpath(p, root).replace(os.sep, "/")
            if rel.startswith(site + "/") and rel.endswith(".html") and "/" not in rel[len(site) + 1:]:
                if mo.OLD_PLAY in open(p, encoding="utf-8", errors="replace").read():
                    fails.append(f"{rel}: listen button still plays rec.f (run media_offload.py)")
    lines.append(f"- share cards + recordings in media repos ({', '.join(mrepos)}): {len(stubs)} placeholders, {seen} links checked")


def main(argv):
    root = os.path.realpath(argv[1])
    report = argv[argv.index("--report") + 1] if "--report" in argv else None
    names = [r["name"] for r in vh.repos()]
    skip = set(names) | set(OTHER_SITES)

    def clone(n):
        p = os.path.join(root, n)
        return p if os.path.isdir(p) else vh.clone_dir(n)

    fails, warns = [], []
    # main site files only (not the linked year sites / video repos)
    main_files = []
    for dp, ds, fs in os.walk(root):
        if dp == root:
            ds[:] = [x for x in ds if x not in skip and x != ".git"]
        else:
            ds[:] = [x for x in ds if x != ".git"]
        main_files += [os.path.join(dp, f) for f in fs]
    msize = sum(os.path.getsize(os.path.realpath(p)) for p in main_files if os.path.exists(p))
    for p in main_files:
        if p.lower().endswith(".mp4"):
            fails.append(f"video file inside the main site: {os.path.relpath(p, root)} (run video_offload.py)")
    seen = 0
    for p in main_files:
        if not p.endswith(TEXT_EXT):
            continue
        s = open(p, encoding="utf-8", errors="replace").read()
        if ".mp4" not in s:
            continue
        rel = os.path.relpath(p, root)
        for m in REL.finditer(s):
            fails.append(f"{rel}: relative video link {m.group(1)} (run video_offload.py)")
        for m in ABS.finditer(s):
            if not re.match(r"video-\d+/", m.group(1)) and not m.group(1).startswith(OTHER_SITES):
                fails.append(f"{rel}: video link {m.group(0)} is not in a video repo (run video_offload.py)")
        for m in HOSTED_ANY.finditer(s):
            seen += 1
            n, path = m.group(1), m.group(2)
            if n not in names:
                fails.append(f"{rel}: {m.group(0)} points at unknown video repo {n} (add it to archive/video_repos/repos.json)")
            elif not os.path.isfile(os.path.join(clone(n), path)):
                fails.append(f"{rel}: {m.group(0)} is missing from {n}")
    lines = [f"- main site: {msize / MB:.0f} MB (Pages limit 1 GB; fail above 950 MB)"]
    if msize > 950 * MB:
        fails.append(f"main site is {msize / MB:.0f} MB, over 950 MB (GitHub Pages publishes at most 1 GB)")
    elif msize > 850 * MB:
        warns.append(f"main site is {msize / MB:.0f} MB; plan to move more out (audio/photos) before 950 MB")
    for i, n in enumerate(names):
        c = clone(n)
        if not os.path.isdir(c):
            lines.append(f"- {n}: no clone here")
            continue
        sz = size_of(c)
        lines.append(f"- {n}: {sz / MB:.0f} MB")
        if sz > 950 * MB:
            fails.append(f"video repo {n} is {sz / MB:.0f} MB, over 950 MB")
        elif sz > 800 * MB and i == len(names) - 1:
            warns.append(f"last video repo {n} is {sz / MB:.0f} MB: ask Sukit to create video-{i + 2} (archive/video_repos/README.md)")
    for o in OTHER_SITES:
        d = os.path.join(root, o)
        if os.path.isdir(d):
            sz = size_of(os.path.realpath(d))
            lines.append(f"- {o}: {sz / MB:.0f} MB")
            if sz > 950 * MB:
                fails.append(f"{o} is {sz / MB:.0f} MB, over 950 MB")
            elif sz > 850 * MB:
                warns.append(f"{o} is {sz / MB:.0f} MB; its videos should move to a video repo too")
    lines.append(f"- video links checked: {seen}")
    media_check(root, main_files, clone, fails, lines)
    out = ["# Video hosting + size check: " + ("FAIL" if fails else "PASS"), ""] + lines + [""]
    out += [f"- FAIL: {f}" for f in fails[:200]] + [f"- WARN: {w}" for w in warns]
    if report:
        open(report, "w", encoding="utf-8").write("\n".join(out) + "\n")
    for f in fails[:40]:
        print("VIDEO_HOST FAIL:", f)
    for w in warns:
        print("VIDEO_HOST WARN:", w)
    print(f"VIDEO_HOST check: {'FAIL (%d)' % len(fails) if fails else 'PASS'} · " + " · ".join(x[2:] for x in lines))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
