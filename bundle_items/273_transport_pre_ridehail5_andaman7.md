# 273_transport_pre_ridehail5_andaman7

Thread "Videos: Transport committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day" (1 Dec 11:51 UTC, item 273, URGENT). Both meetings are Thu 3 Dec (Andaman 7 starts 02:30 UTC, ride-hail 5 at 03:00 UTC), so please publish before then.

**One self-contained file.** `273_transport_pre_ridehail5_andaman7.sh` (14.1 MB, md5 7e420710) carries both web videos, their Thai caption files and posters (base64 tar.gz, sha256 checked). Run with `HUB=<hub clone> bash 273_transport_pre_ridehail5_andaman7.sh`. Idempotent, no git, no network; prints "273_transport_pre_ridehail5_andaman7 OK". Ends by moving the mp4s to the video repos ($BUILD/video_offload.py): ride-hail 5 is a MOVE (new), Andaman 7 is a REPLACE of video-2 transport/2569/media/sub-andamanport-v7pre.mp4 (re-rendered, same name).

**Needs item 272 (ride-hail row 5) first.** Tested on origin/main 823fb68c + item 272 (commit f73f9b27).

## What goes live
| Committee | Meeting | Source (Rpublic = 1) | Video |
|---|---|---|---|
| Transport: ride-hail sub | 5, Thu 3 Dec 2569 10.00, CA 320 floor 3 | notice ว1071 dated 27 Nov 2569 (ref 11295671); "last time" = meeting 4 press summary | NEW ก่อนการประชุม 1:59 |
| Transport: Andaman port sub | 7, Thu 3 Dec 2569 09.30, CA 427 floor 4 | notice ว1076 (ref 11284271) + full agenda (ref 11299855); "last time" = meeting 6 press summary (ref 11299825) | REMADE ก่อนการประชุม 2:45 (was 2:29) |

Why Andaman 7 is remade: the full agenda has 2 matters under item 3 (3.1 as before, plus 3.2 questions on the investment model of the Khlong Thai new city project, to prepare a joint meeting on 17 Dec with OTP, NESDC and NSC). The old video said 1 matter. Item 2 now also says "minutes of meeting 6".

1080x1920, Thai voice + English subtitles burned in (one version), kind "pre", old book logo, chairs with official photos.

## Pages touched
transport/2569/sub-ridehail.html + .json (media of row 5, CAPS ridehail-5p), sub-andamanport.html + .json (media of row 7, CAPS andamanport-7p, dur 2:45), posters + Thai .vtt, share pages s/v-ridehail-5-pre.html (new) and s/v-andamanport-7-pre.html (new card); video_share.py rebuilds the other Transport share pages as usual. Home page unchanged (subcommittee videos).

## Checks
- Clean clone of origin/main 823fb68c, item 272 applied, then 273 with I97_TEST_NO_OFFLOAD=1 and fresh video clones: "OK"; second run no change (write-tree b7ec8394 both times).
- Phone view (390 px): ride-hail #read-5 and Andaman #read-7 show the before-meeting video and poster; no script errors.
- Every fact checked against the notices, agenda and summaries by the spec check (0 misses); layout OK; legal check STOP 0 · WARN 0 for both; legal pack PDFs made.

## Human read (1 Dec 2569)
- Ride-hail 5: agenda said as the notice says; invited bodies are government only (Department of Mental Health, OCPB, Trade Competition Commission office). Meeting 4 recap: the three platform companies are NOT named ("ผู้แทนผู้ประกอบการแพลตฟอร์ม 3 บริษัท"); "เห็นควร" is said as the subcommittee's view, never as a resolution. Presiding chair not stated (matches item 272).
- Andaman 7: matter 3.2 said only as the agenda says (questions on the investment model, preparation for 17 Dec); no project company or private body named. Meeting 6 recap: observations only, private bodies not named (matches item 272).
- Nothing is said to be decided; no one is said to be at fault. People: only the subcommittee chairs and committee chair, full titles.
- Result: OK to publish.

STATUS: READY
