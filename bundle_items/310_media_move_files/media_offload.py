#!/usr/bin/env python3
"""Move share-card pictures and listen-button recordings out of the main site into a media repo (video-3, ...).

Thread "Site: Move videos to a separate video site", 7 Dec 2569. The main site (sangsukit.github.io = parliamentx.com)
was 891 MB of GitHub Pages' 1 GB after bundle 72, growing about 110 MB a week. Videos already live in the video repos
(video_offload.py). This does the same for the two biggest kinds of media that are only ever named by literal paths:

  <slug>/<year>/img/s/*.jpg, img/share/*.jpg, img/v/*.jpg   1200x630 share cards (share.py, link_share.py, video_share.py);
        named only in share pages: og:image / twitter:image (full address), <img src="../img/s/..."> and JSON-LD.
  <slug>/<year>/audio/*.mp3                                 listen-button recordings (say_audio.py); named only in
        <slug>/<year>/audio/index.json ("f", relative to the site folder).

Visitors see no change: the files are served from the same address with /video-N/ in front
(https://parliamentx.com/video-3/labour/2569/img/s/25-ab12cd34.jpg), same origin as before.

Usage:  python3 media_offload.py <main site repo> [--dry-run] [--report FILE]
  - each such file that a page (or audio/index.json) names is copied into the first repo in archive/video_repos/repos.json
    marked "media": true that has room (cap_mb), under the SAME path, and replaced in the main site by an EMPTY placeholder
    file of the same name. The placeholder keeps the build tools working unchanged: share.py / link_share.py /
    video_share.py only draw a card when its file is missing, say_audio.py / audio_needed.py only record when the file
    is missing. Names carry a content hash, so a file already hosted under the same path is never copied again;
  - links are rewritten in every .html/.json/.js/.xml file: "../img/s/x.jpg" -> "/video-3/<path>",
    "https://parliamentx.com/<path>" -> "https://parliamentx.com/video-3/<path>";
  - audio/index.json keeps "f" (the tools read it) and gets "u": "/video-3/<path>"; pages play rec.u||rec.f
    (the easy_layer.html line `new Audio(rec.f)` is patched in every page that still has the old line);
  - files no page names are LEFT ALONE (they might be named some other way); the report lists them;
  - one local commit per changed media repo ("Media: ..."); push + merge it BEFORE the main site, like the videos;
  - idempotent: a second run changes nothing. Safe with hard-linked copies (never writes into an existing file).
Clones at /home/user/<repo> (VIDEO_CLONE_ROOT); a missing clone stops the run before anything changes. Exit 1 when the
media repos are full: Sukit creates the next repo, then add it to repos.json with "media": true (video_repos/README.md).
check/video_host_check.py checks the result in site_check.sh.
"""
import json
import os
import re
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import video_host as vh  # noqa: E402

MB = 1024 * 1024
TEXT_EXT = (".html", ".json", ".js", ".xml")
SKIP_DIRS = {".git", ".github", "node_modules"}
MEDIA = re.compile(r"^[\w-]+/\d{4}/(?:img/(?:s|share|v)/[\w.-]+\.jpg|audio/[\w.-]+\.mp3)$")
REL_J = re.compile(r"""(?<![\w/.:%-])((?:\.\.?/)*(?:[\w-]+/)*[\w.-]+\.jpg)(?=["'\s)<>?#,\\]|$)""")
ABS_J = re.compile(r"https?://(?:parliamentx\.com|sangsukit\.github\.io)/((?:[\w.-]+/)*[\w.-]+\.jpg)")
OLD_PLAY = "new Audio(rec.f)"
NEW_PLAY = "new Audio(rec.u||rec.f)"


def media_repos():
    return [r for r in vh.repos() if r.get("media")]


def walk(root):
    for d, ds, fs in os.walk(root):
        ds[:] = [x for x in ds if x not in SKIP_DIRS]
        for f in fs:
            yield os.path.join(d, f)


def tree_size(root):
    return sum(os.path.getsize(p) for p in walk(root) if not os.path.islink(p))


def hosted_media(repos):
    """{path: repo} for every media file already in a media repo clone (first repo wins)."""
    m = {}
    for r in repos:
        c = vh.clone_dir(r["name"])
        for p in walk(c):
            rp = os.path.relpath(p, c).replace(os.sep, "/")
            if MEDIA.match(rp):
                m.setdefault(rp, r["name"])
    return m


def is_audio_index(rel):
    return rel.endswith("/audio/index.json")


def norm(rd, tok):
    return os.path.normpath(os.path.join(rd, tok)).replace(os.sep, "/")


def text_refs(s, rd):
    """Media paths (relative to the site root) named in one text file."""
    out = set()
    for m in ABS_J.finditer(s):
        out.add(m.group(1))
    for m in REL_J.finditer(s):
        out.add(norm(rd, m.group(1)))
    return {p for p in out if MEDIA.match(p)}


def audio_refs(path, rel):
    site = os.path.dirname(os.path.dirname(rel))          # <slug>/<year>
    try:
        idx = json.load(open(path, encoding="utf-8"))
    except Exception:
        return site, None, set()
    refs = {norm(site, e["f"]) for e in idx.values() if isinstance(e, dict) and e.get("f")}
    return site, idx, {p for p in refs if MEDIA.match(p)}


def rewrite_text(s, rd, where):
    def a(m):
        r = where(m.group(1))
        return f"{vh.SITE}/{r}/{m.group(1)}" if r else m.group(0)

    def rl(m):
        p = norm(rd, m.group(1))
        r = where(p) if MEDIA.match(p) else None
        return f"/{r}/{p}" if r else m.group(0)

    s = ABS_J.sub(a, s) if ".jpg" in s else s
    s = REL_J.sub(rl, s) if ".jpg" in s else s
    return s.replace(OLD_PLAY, NEW_PLAY)


def write_atomic(path, text):
    tmp = path + ".tmp-media"
    with open(tmp, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
        f.write(text)
    shutil.copymode(path, tmp)
    os.replace(tmp, path)


def make_placeholder(path):
    os.remove(path)                    # never truncate in place: the copy may be hard-linked to a real clone
    open(path, "w").close()


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    hub = os.path.abspath(argv[1])
    dry = "--dry-run" in argv
    report = argv[argv.index("--report") + 1] if "--report" in argv else None
    repos = media_repos()
    if not repos:
        print("media_offload: no repo in archive/video_repos/repos.json has \"media\": true; nothing to do.")
        return 0
    for r in repos:
        if not os.path.isdir(os.path.join(vh.clone_dir(r["name"]), ".git")):
            print(f"STOP: media repo clone {vh.clone_dir(r['name'])} is missing. Attach Sangsukit/{r['name']} (push) and clone it there.")
            return 1
    hosted = hosted_media(repos)
    size = {r["name"]: tree_size(vh.clone_dir(r["name"])) for r in repos}
    cap = {r["name"]: int(r.get("cap_mb", 900)) * MB for r in repos}

    # 1. media files in the main site: real ones and empty placeholders
    local, stubs = {}, set()
    for p in walk(hub):
        rp = os.path.relpath(p, hub).replace(os.sep, "/")
        if MEDIA.match(rp) and not os.path.islink(p):
            if os.path.getsize(p) == 0:
                stubs.add(rp)
            else:
                local[rp] = p

    # 2. which of them are named somewhere
    texts = [p for p in walk(hub) if p.endswith(TEXT_EXT)]
    linked, indexes = set(), []
    for t in texts:
        rel = os.path.relpath(t, hub).replace(os.sep, "/")
        if is_audio_index(rel):
            site, idx, refs = audio_refs(t, rel)
            if idx is not None:
                indexes.append((t, site, idx))
            linked |= refs
            continue
        s = open(t, encoding="utf-8", errors="surrogateescape").read()
        if ".jpg" in s:
            linked |= text_refs(s, os.path.dirname(rel))

    # 3. move each named real file; leave the rest
    log, moved, kept, changed = [], [], [], set()
    for rp in sorted(local):
        src = local[rp]
        if rp not in linked:
            kept.append(rp)
            continue
        n = os.path.getsize(src)
        repo = hosted.get(rp)
        if repo:
            log.append(f"already in {repo}: {rp}")
        else:
            repo = next((r["name"] for r in repos if size[r["name"]] + n <= cap[r["name"]]), None)
            if not repo:
                print(f"STOP: every media repo is full ({', '.join(f'{k} {v / MB:.0f} MB' for k, v in size.items())}). "
                      f"Sukit must create the next one (archive/video_repos/README.md). Stopped at {rp}; "
                      f"files before it were moved, run again after adding the repo.")
                break
            dst = os.path.join(vh.clone_dir(repo), rp)
            log.append(f"MOVE to {repo} ({n / 1024:.0f} KB): {rp}")
            if not dry:
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                shutil.copy2(src, dst)
            size[repo] += n
            hosted[rp] = repo
            changed.add(repo)
        moved.append(rp)
        if not dry:
            make_placeholder(src)
    else:
        repo = True
    full = repo is None

    orphans = sorted(p for p in stubs if p not in hosted)   # placeholder with no hosted copy: a broken file

    # 4. rewrite links + the play line
    files_changed = 0
    for t in texts:
        rel = os.path.relpath(t, hub).replace(os.sep, "/")
        if is_audio_index(rel):
            continue
        s = open(t, encoding="utf-8", errors="surrogateescape").read()
        if ".jpg" not in s and OLD_PLAY not in s:
            continue
        ns = rewrite_text(s, os.path.dirname(rel), hosted.get)
        if ns != s:
            files_changed += 1
            if not dry:
                write_atomic(t, ns)

    # 5. audio/index.json: add "u" (served address) next to "f" (kept for the recording tools)
    idx_changed = 0
    for t, site, idx in indexes:
        ch = False
        for e in idx.values():
            if not isinstance(e, dict) or not e.get("f"):
                continue
            p = norm(site, e["f"])
            r = hosted.get(p)
            if r and e.get("u") != f"/{r}/{p}":
                e["u"] = f"/{r}/{p}"; ch = True
            elif not r and "u" in e:
                del e["u"]; ch = True
        if ch:
            idx_changed += 1
            if not dry:
                old = open(t, encoding="utf-8").read()
                write_atomic(t, json.dumps(idx, ensure_ascii=False, indent=1) + ("\n" if old.endswith("\n") else ""))

    # 6. one local commit per changed media repo
    if not dry:
        for r in sorted(changed):
            c = vh.clone_dir(r)
            subprocess.run(["git", "-C", c, "add", "-A"], check=True)
            subprocess.run(["git", "-C", c, "commit", "-qm",
                            f"Media: {sum(1 for x in log if x.startswith(f'MOVE to {r} '))} share card / listen file(s) from the main site"],
                           check=False)

    out = [f"# media_offload {'(dry run) ' if dry else ''}{hub}", ""]
    out += [f"- {r['name']}: {size[r['name']] / MB:.1f} MB of {cap[r['name']] / MB:.0f} MB" for r in repos]
    out += [f"- moved/confirmed {len(moved)} file(s) ({sum(1 for x in log if x.startswith('MOVE'))} new), "
            f"rewrote {files_changed} page/data file(s), {idx_changed} audio/index.json file(s)",
            f"- left in place (nothing names them): {len(kept)}",
            f"- empty placeholders with no hosted copy (broken, must be fixed): {len(orphans)}", ""]
    out += [f"  - ORPHAN {p}" for p in orphans[:100]]
    out += [f"  - kept {p}" for p in kept[:200]]
    out += ["", "## Log"] + [f"- {x}" for x in log if x.startswith("MOVE")]
    text = "\n".join(out) + "\n"
    if report:
        open(report, "w", encoding="utf-8").write(text)
    print("\n".join(out[:7 + len(repos)]))
    return 1 if (full or orphans) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
