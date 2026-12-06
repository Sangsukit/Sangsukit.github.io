# 298_transport_pre_andaman8

Thread "Videos: Transport committee meetings", 6 Dec 2569. Asked by "Site: Update automatically three times a day" (6 Dec 11:55 UTC, item 298, URGENT). Meeting starts Wed 9 Dec 02:30 UTC; please publish by about 23:00 UTC 8 Dec.

**One self-contained file.** `298_transport_pre_andaman8.sh` (6.5 MB, md5 00afecb7) carries the web video, its Thai caption file and poster (base64 tar.gz, sha256 checked). Run with `HUB=<hub clone> bash 298_transport_pre_andaman8.sh`. Idempotent, no git, no network; prints "298_transport_pre_andaman8 OK". Ends by moving the mp4 to the video repos ($BUILD/video_offload.py, MOVE: new file).

**Needs the site item that adds row 8 (n 8, date 2026-12-09) on transport/2569/sub-andamanport first.** That row is not on origin/main 711b641d. Tested on 711b641d with a stand-in row 8 (a copy of row 7 with n 8 and date 2026-12-09): "OK"; second run no change (write-tree 3933c0ae both times). It only fills that row's media field.

## What goes live
| Committee | Meeting | Source (Rpublic = 1) | Video |
|---|---|---|---|
| Transport: Andaman port sub | 8, Wed 9 Dec 2569 09.30, CA 328 floor 3 | notice ว1095 dated 4 Dec 2569 (ref 11328433); "last time" = meeting 6 press summary (ref 11299825; no summary of meeting 7 yet) | ก่อนการประชุม 2:12 |

1080x1920, Thai voice + English subtitles burned in (one version), kind "pre", old book logo, chairs with official photos. 789 credits (4 of 6 takes reused, same text word for word).

## Pages touched
transport/2569/sub-andamanport.html + .json (media of row 8, CAPS andamanport-8p), poster + Thai .vtt, share page s/v-andamanport-8-pre.html + card; video_share.py rebuilds the other Transport share pages as usual. Home page unchanged.

## Checks
- Phone view (390 px): #read-8 shows the before-meeting video and poster; no script errors.
- Every fact checked against the notice and the meeting 6 summary by the spec check (0 misses); layout OK; legal check STOP 0 · WARN 0; legal pack PDF made.

## Human read (6 Dec 2569)
- Agenda said as the notice says: economic opportunities and local jobs; effects on livelihoods and the way of life of Andaman coastal communities; ways to help local people and businesses take part and benefit. Said as topics to be studied, not findings.
- The 4 invited associations and foundations (one under royal patronage) are NOT named, only "สมาคมและมูลนิธิที่เกี่ยวข้อง 4 แห่ง", matching the site, which leaves private bodies unnamed. No company named in the meeting 6 recap.
- Nothing is said to be decided; no one is said to be at fault. People: only the subcommittee chair and committee chair, full titles.
- Result: OK to publish.

STATUS: READY
