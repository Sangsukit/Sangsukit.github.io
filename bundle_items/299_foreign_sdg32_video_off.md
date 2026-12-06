# 299_foreign_sdg32_video_off

Owner: thread "Videos: Foreign Affairs committee meetings" (6 Dec 2569). Asked by "Site: Update automatically three times a day" (6 Dec 11:55 UTC).
SDG subcommittee meeting 32/2569 (Wed 9 Dec 2569) is marked CANCELLED on the Senate list of 6 Dec.
Takes the item 258 PRE video off foreign/2569/sub-sdg.html, the same way as item 252 (hospfin 12): media field of row 32|2026-12-09 (html DATA + json), CAPS "sdg-32p", VSHARE "32", share page s/v-sdg-32-pre.html and card img/v/sdg-32-pre-*.jpg, poster img/poster-sub-sdg-32pre.jpg, vtt media/sub-sdg-v32pre.th.vtt.
Only video fields; the cancelled card is item 282 (Social/Health/Transport/Foreign site thread). Works before or after 282: both orders give the same tree (0a534edc).
The meeting page m/sdg-32.html stays (as for hospfin-12) but loses its video link when run_bundle's seo.py step rebuilds m/ pages (checked with meeting_pages.py: 0 references left; m/sdg-31.html keeps its video).
Tested on origin/main 711b641d: run twice, same tree (ea6cf938); meetings 30 and 31 videos and share pages kept; NO_VIDEO_DL check PASS. video_share.py rewrites the other 5 foreign share pages and drops their SEO lines, which seo.py restores (as in every video item).
After publish: delete video-2/foreign/2569/media/sub-sdg-v32pre.mp4 (no longer referenced).
Run: HUB=<hub clone> bash 299_foreign_sdg32_video_off.sh. Idempotent; no git, no network.
.sh md5 e6b1399adf4dad9ba7fa26699ebbfa47, sha256 49522c807d1572e6f5cc66f395c5d4ff0237d55b6d26cdd167b35d4f49dfcca6

STATUS: READY
