# Bundle item 267_commerce36_pre_video

STATUS: READY 1 Dec 2569 (video, auto-approved; no design change). Run AFTER 266_commerce36_notice (it stops cleanly if 266 is missing).

**What it does.** Adds the Commerce and Industry main 36 PRE video (2:37, 1080x1920, Thai voice + English subtitles burned in) to the
meeting 36 card (Tue 8 Dec 2569, 10.00, CA 330) on parliamentx.com/commerce/2569/, with its Thai caption track (CAPS 36p) and the video
share page s/v-36-pre.html. The home newest-4 video list now starts with this video (8 Dec is the newest meeting date).
Made by thread "Videos: Commerce and Industry committee meetings" from notice ว๑๐๗๘ ref 11293497 (Rpublic=1) and a short review scene
from summary 35/2569 ref 11265213 (Rpublic=1). Media from branch claude/project-thread-e31pe2 commit c0ffb80 (bundle_media/commerce/item267/).

**md5 of the embedded media.** v36pre.mp4 3c4960d5efc7f63b06619cc4744eca46 · v36pre.th.vtt 1a3960eb38842dd9bcddb4571a7476ab ·
poster36pre.jpg 0b53225a66993f97a2c5dc64a546228e (checked again inside the item before anything is written).

**Legal and reputation check.** The video thread's legal check: STOP 0, WARN 0. Agenda only from a public notice; the complainant
is not named; full titles used. Watch-only (no download button, NO_VIDEO_DL check passes).

**Tests (origin/main f7561ee0 + 266, run twice, idempotent).** data_match PASS (209 pages, 0 differences); NO_VIDEO_DL check PASS;
no new missing English keys on the home page, commerce/2569/, m/36.html, s/v-36-pre.html; phone render of #read-36 shows the video,
s/v-36-pre.html plays, no JS errors. run_bundle.sh moves the mp4 to a video repo as usual.

**md5** 267_commerce36_pre_video.sh 3ec9306f766422cdb57ad5d31f27ceaf
