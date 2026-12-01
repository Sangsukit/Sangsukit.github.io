# Bundle item 276_energy_post52 (thread "Videos: Energy committee meetings", 1 Dec 2569)

Routine content under AUTO UPDATES (new auto-approved video). No design change. Goes after item 275 (queued by the Energy site thread), which puts the meeting 52 easy-read summary from the approved minutes (ref 11296615) on the card. This item touches only meeting 52's "media", so it also applies cleanly without 275.

## What it does
- Adds the Energy POST video for main meeting 52/2569 (Tue 24 Nov 2569). Its source is the approved minutes, ref 11296615, Rpublic=1, with no part marked closed. 7:40, 1080x1920, Thai voice with English subtitles burned in (one version), kind="post", label วิดีโอสรุปผลการประชุม.
- Meeting 52 now carries two videos: the live PRE video (v52pre, unchanged) and the new POST video (v52). Same data shape as meeting 51 (item 240); the before/after layer shows the pre video first.
- Touches only meeting 52's "media" in energy/2569/index.html DATA + meetings.json, the CAPS track, the new share page s/v-52.html with its card, the other Energy share pages' "more videos" lists, and the home newest-video list. video_offload moves v52.mp4 to a video repo; v52pre.mp4 is byte-identical to the hosted copy.

## Content checks
- Every on-screen fact is quoted from the approved minutes in the sources pack. Numbers were checked against the page images, not the OCR text.
- Not named, matching item 275: the French SMR company, the Phuket plant operators, the Surin biomass plant, the petroleum producer, the university on the 26–28 Nov trip, the banks, and the vice-chair who reported on COP31 (named only by role). Secretaries and agency representatives are not named.
- The draft report's suggestions are worded as proposals still under consideration, not resolutions. Extra bodies are named only by their official names.
- The start time is 15.40, from the minutes (the notice said 15.30).
- Legal check on the video: STOP 0, WARN 0.

## Self-contained
One file. v52.mp4 (16,741,878 bytes), v52.th.vtt, poster52.jpg plus the unchanged v52pre.mp4/.th.vtt/poster52pre.jpg ride as base64 tar.gz after __PAYLOAD_BELOW__, sha256-checked before use.

## Tests
On origin/main 823fb68c (hub #118; video clones at main): two runs gave the same tree (ef6025e1...), and the second run changed 0 files. seo.py apply leaves only the known shallow-clone uploadDate differences. data_match PASS (209 pages). The browser part of site_check cannot start in this container; please run it in the bundle.

md5 of the .sh: 51bdc6ce9d093ffb2fc8903e2d1966f8

STATUS: READY
