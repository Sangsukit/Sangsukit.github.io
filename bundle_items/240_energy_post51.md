# Bundle item 240_energy_post51 (thread "Videos: Energy committee meetings", 1 Dec 2569)

Routine content under AUTO UPDATES (new auto-approved video). No design change. Goes after item 237 (already live in bundle 64), which put the meeting 51 summary (ref 11254543) on the card.

## What it does
- Adds the Energy POST video for main meeting 51/2569 (Tue 17 Nov 2569, summary ref 11254543, Rpublic=1): 5:38, 1080x1920, Thai voice with English subtitles burned in (one version), kind="post", label วิดีโอสรุปผลการประชุม.
- Meeting 51 now carries two videos: the live PRE video (v51pre, unchanged) and the new POST video (v51). Same data shape as Agriculture 39 and Health 32; the before/after layer shows the pre video first.
- Touches only meeting 51's "media" in energy/2569/index.html DATA + meetings.json, the CAPS track, the new share page s/v-51.html with its card, the other Energy share pages' "more videos" lists, and the home newest-video list. video_offload moves v51.mp4 to a video repo; v51pre.mp4 is byte-identical to the hosted copy.

## Content checks
- Every on-screen fact is quoted from the summary in the sources pack. The Japanese company and its product are not named; the secretary is not named; the waste subcommittee's points are worded as preliminary observations and proposals, not resolutions. Extra bodies are named only by their official names.
- Legal check on the video: STOP 0, WARN 0.

## Self-contained
One file. v51.mp4 (12,053,865 bytes), v51.th.vtt, poster51.jpg plus the unchanged v51pre.mp4/.th.vtt/poster51pre.jpg ride as base64 tar.gz after __PAYLOAD_BELOW__, sha256-checked before use.

## Tests
On origin/main fb56dee1 (hub #115; video clones at main): two runs gave the same tree (a3eabb1c...), the second run changed 0 text files; seo.py apply leaves only the known shallow-clone uploadDate differences; data_match PASS (209 pages). The browser part of site_check cannot start in this container; please run it in the bundle.

md5 of the .sh: 041bf4ab5cecdd7ee7d34d6b3641c6a5

STATUS: READY
