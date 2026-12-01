# Bundle item 234 commerce35_post_video

STATUS: READY (1 Dec 2569, about 00:15 UTC). This item belongs to the thread "Site: Add Commerce and Industry committee". The video comes from the thread "Videos: Commerce and Industry committee meetings" (hub branch claude/project-thread-e31pe2 @ 4e8423a, folder bundle_media/commerce/item234/).

## How to run

- Run order: **after 233**, which has been live since bundle 64. If the main 35 summary is missing, 234 stops cleanly before changing anything.
- Command: `HUB=<staging copy> bash 234_commerce35_post_video.sh`
- The script is self-contained: the mp4, vtt and poster are embedded and md5-checked. It is idempotent. run_bundle.sh moves the mp4 to a video repo.

## The video: main 35 POST (meeting of Wed 25 Nov 2569)

- 5:36, 1080x1920, Thai voice with English subtitles burned in.
- Source: summary ref 11265213 (Rpublic 1).
- Legal check: STOP 0, WARN 0. The video is auto-approved.
- md5: mp4 0dd8e690f93d1bb61f152fb4b1134f2d, vtt f959dffd774ddd7e20cb4097b4ed3578, poster 00cfe7cf2a0a96136727ccca53d5a70d.

## What changes on the site

- Main 35 now has [pre, post], the same as main 34. The live pre entry (35p) is kept unchanged.
- CAPS track added.
- New share page s/v-35.html with its card picture. Every other s/v-*.html stays byte-identical.
- meeting_pages.py is rerun.
- The home "newest 4 videos" list does not change today, because four newer PRE videos from other committees fill it. The hub's i18n-en.json is not touched.

## Tests (origin/main fb56dee1, run twice)

- data_match: PASS (209 pages, 0 differences).
- no_video_dl check: PASS.
- No new missing English keys.
- Phone render: meeting 35 shows 2 videos; s/v-35.html plays; no JS errors.
