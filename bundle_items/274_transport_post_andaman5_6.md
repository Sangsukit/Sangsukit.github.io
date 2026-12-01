# 274_transport_post_andaman5_6

Thread "Videos: Transport committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day" (1 Dec 11:51 UTC, item 274). Runs after 272 (summaries) and 273.

**One self-contained file.** `274_transport_post_andaman5_6.sh` (37 MB, md5 ade48fc3) carries the web videos, Thai caption files and posters (base64 tar.gz, sha256 checked). Run with `HUB=<hub clone> bash 274_transport_post_andaman5_6.sh`. Idempotent, no git, no network; prints "274_transport_post_andaman5_6 OK". Ends by moving the mp4s to the video repos ($BUILD/video_offload.py). Both rows already have a live PRE video: the item replaces the media field whole, so it also carries the live PRE files (sub-andamanport-v5pre.* from video-1, v6pre.* from video-2, byte-identical); offload re-points them to the same copies.

**Needs item 272 (Andaman 5 and 6 summaries).** Tested on origin/main 823fb68c + 272 + 273.

## What goes live
| Committee | Meeting | Source (Rpublic = 1) | Video |
|---|---|---|---|
| Transport: Andaman port sub | 5, Thu 19 Nov 2569 09.30, CA 427 | press summary ref 11299805 | หลังการประชุม 3:25 |
| Transport: Andaman port sub | 6, Thu 26 Nov 2569 09.30, CA 427 | press summary ref 11299825 | หลังการประชุม 4:19 |

1080x1920, Thai voice + English subtitles burned in (one version), kind "post", old book logo, chairs with official photos. On each panel the PRE video stays first, POST second.

## Pages touched
transport/2569/sub-andamanport.html + sub-andamanport.json (media of rows 5 and 6, CAPS andamanport-5 / -6; pre keys unchanged), posters + Thai .vtt, share pages s/v-andamanport-5.html and s/v-andamanport-6.html + cards; video_share.py rebuilds the other Transport share pages as usual. Home page unchanged.

## Checks
- Clean clone of origin/main 823fb68c, items 272 and 273 applied, then 274 with I97_TEST_NO_OFFLOAD=1 and fresh video clones: "OK"; second run no change (write-tree 7df58728 both times). Live PRE vtt/poster files unchanged.
- Phone view (390 px): #read-5 and #read-6 show the before-meeting video first and the after-meeting video below; no script errors.
- Every fact checked against the two summaries (qcheck bad 0); layout OK; legal check STOP 0 · WARN 0 for both; legal pack PDFs made.

## Human read (1 Dec 2569)
- Only the two published press summaries (Rpublic = 1). Presiding chair named because both summaries state it (นางสาวนิชาภา สุวรรณนาค).
- Meeting 5: only state agencies named (DRT, SRT, DOH, DRR). Chumphon–Ranong railway figures (about 109 km, about 29,000 million baht, budget request for 2571) said as SRT's information, not as approved. Subcommittee suggestions said as its views; มติ only from the resolution heading.
- Meeting 6: the private shipping company is NOT named ("ผู้แทนภาคเอกชนด้านการขนส่งทางเรือ"), matching item 272. Named: DIPROM, the Thai Chamber of Commerce / Board of Trade, the freight forwarders' association (bodies named in the summary, no persons). LCB Platform said as a proposal.
- Nothing is said to be anyone's fault. People: only the subcommittee chair and committee chair, full titles.
- Result: OK to publish.

STATUS: READY
