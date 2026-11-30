# Item 245: Agriculture livestock subcommittee 22 PRE-meeting video (meeting Wed 2 Dec 2569, 14.00, CA 319)

Thread: "Site: Build Agriculture committee archive", 30 Nov 2569. Asked by "Site: Update automatically three times a day".
Depends on: 244_agri41_agenda_livestock22 (adds time, room and agenda to the livestock 22 card). Run 244 first.

What it does (agriculture/2569 only):
- copies sub-livestock-v22pre.mp4 (2:07, 1080x1920, Thai voice + English subtitles burned in, one version),
  sub-livestock-v22pre.th.vtt and poster-sub-livestock-22pre.jpg from this item's _files folder (ITEM_FILES);
- sets only the "media" field of livestock meeting 22 (2026-12-02) in the DATA line of sub-livestock.html and in
  sub-livestock.json, adds the Thai caption track (CAPS key livestock-22p), kind="pre", label "วิดีโอก่อนการประชุม";
- makes the share page s/v-livestock-22-pre.html + card img/v/livestock-22-pre-*.jpg (video_share.py CARD_BIG=1), runs
  no_video_dl and seo.py apply; share pages that are already live are restored byte for byte;
- moves the mp4 to the video repos (video_offload.py) and refuses to finish if an mp4 stays on the main site.
  Push + merge the video repo BEFORE the main site.

Source of the video: thread "Videos: Agriculture committee meetings", branch claude/project-thread-uf9igb, commit b95bbd4d,
folder bundle_items/drop_agri_livestock22pre/ (master md5 3fff267a; LEGAL_SUMMARY.md STOP 0 / WARN 0; facts from notice
ว๑๐๖๘, ref 11274526, plus the meeting 20 newsletter as background; nobody named as presiding).

Tested 30 Nov 2569 on a fresh worktree of origin/main ec757c31 after item 244 (I97_TEST_NO_OFFLOAD=1, VIDEO_CLONE_ROOT stub):
run twice, second run identical; legal_check STOP 0 / WARN 0; no_video_dl --check PASS; #read-22 plays the video in Thai
and English at 400 px, share page OK, livestock 21 and main 41 videos still play from /video-2/, existing share pages
unchanged, 0 page errors. Run from the branch copy (media files change md5 when written to the shared folder).

STATUS: READY
