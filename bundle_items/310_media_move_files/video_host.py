"""Where the site's videos live (thread "Site: Move videos to a separate video site", 13 Nov 2569).

The main site (sangsukit.github.io = parliamentx.com) hit GitHub Pages' 1 GB limit, so every .mp4 moves to free
"video repos" (Sangsukit/video-1, video-2, ...). Because parliamentx.com is the main site's custom domain, each video
repo is served at https://parliamentx.com/video-N/ (same origin: players, captions and share pages keep working).
A video keeps its path inside the video repo:  labour/2569/media/v25.mp4 -> /video-1/labour/2569/media/v25.mp4

Page data and share pages link videos ROOT-RELATIVE ("/video-1/labour/2569/media/v25.mp4"); places that need a full
address (og:video, JSON-LD contentUrl) use "https://parliamentx.com/video-1/...".

Helpers for tools that used to assume "media/vNN.mp4" sits next to the page (video_share.py, seo.py, checks):
  is_hosted(src)              True for /video-N/... or https://parliamentx.com/video-N/...
  abs_url(base, src)          full address for og/JSON-LD (base = page folder URL ending in "/")
  page_src(src, prefix="")    what to put in src="" on a page that is `prefix` deep ("../" for s/ share pages)
  local_path(site_dir, src)   the file on disk (site folder for relative src, video repo clone for hosted src)
"""
import json
import os
import re
from urllib.parse import urlsplit

SITE = "https://parliamentx.com"
OLD_SITE = "https://sangsukit.github.io"
HERE = os.path.dirname(os.path.abspath(__file__))
REPOS_JSON = os.environ.get("VIDEO_REPOS_JSON") or os.path.join(HERE, "..", "video_repos", "repos.json")   # env: tests only
CLONE_ROOT = os.environ.get("VIDEO_CLONE_ROOT", "/home/user")
HOSTED = re.compile(r"^(?:https?://(?:parliamentx\.com|sangsukit\.github\.io))?/(video-\d+)/(.+)$")


def repos():
    """[{"name": "video-1", "cap_mb": 900}, ...] in fill order."""
    with open(REPOS_JSON, encoding="utf-8") as f:
        return json.load(f)["repos"]


def clone_dir(name):
    return os.path.join(CLONE_ROOT, name)


def is_hosted(src):
    return bool(src) and bool(HOSTED.match(src))


def split_hosted(src):
    """'/video-1/labour/2569/media/v25.mp4' -> ('video-1', 'labour/2569/media/v25.mp4'); None if not hosted."""
    m = HOSTED.match(src or "")
    return (m.group(1), m.group(2)) if m else None


def abs_url(base, src):
    if not src:
        return src
    if src.startswith(("http://", "https://")):
        return src
    if src.startswith("/"):
        return SITE + src
    return base + src


def page_src(src, prefix=""):
    if not src or src.startswith(("http://", "https://", "/")):
        return src
    return prefix + src


def local_path(site_dir, src):
    h = split_hosted(src)
    if h:
        return os.path.join(clone_dir(h[0]), h[1])
    if src.startswith(("http://", "https://")):
        return os.path.join(site_dir, os.path.basename(urlsplit(src).path))
    return os.path.join(site_dir, src)
