# Item 230: Agriculture main 41 PRE-meeting video (meeting TODAY Mon 30 Nov 2569, 15.00 Bangkok = 08:00 UTC)

Thread: "Site: Build Agriculture committee archive", 29 Nov 2569.
Depends on: 229_agri41_live22_net11_12 (adds the meeting 41 card). Run 229 first, in the same bundle.
URGENT: should be live before 08:00 UTC 30 Nov.

What it does (agriculture/2569 + home page only):
- copies v41pre.mp4 (1:56, 1080x1920, Thai voice + English subtitles burned in, one version), v41pre.th.vtt and
  poster41pre.jpg from this item's _files folder (ITEM_FILES) into agriculture/2569/media and img;
- sets only the "media" field of meeting 41 (2026-11-30) in the DATA line of index.html and in meetings.json,
  adds the Thai caption track (CAPS key 41p), kind="pre", label "วิดีโอก่อนการประชุม";
- makes the share page s/v-41-pre.html + card img/v/41-pre-*.jpg (video_share.py CARD_BIG=1), runs no_video_dl
  and seo.py apply; share pages that are already live are restored byte for byte (no layer is lost);
- home page newest-4 video list gets the 41 video; Agriculture 2569 snapshot "v" count updated;
- moves the mp4 to the video repos (video_offload.py) and refuses to finish if an mp4 stays on the main site.
  Push + merge the video repo BEFORE the main site.

Source of the video: thread "Videos: Agriculture committee meetings", branch claude/project-thread-uf9igb,
commit 7a182572, folder bundle_items/drop_agri41pre/ (LEGAL_SUMMARY.md: STOP 0 / WARN 0; source: notice ว๑๐๖๙,
ref 11274532; nobody named as presiding; no prediction of which subcommittees). mp4 md5 788aae1f.

Tested 30 Nov 2569 on a fresh worktree of origin/main 8a5ec1b9 after item 229 (I97_TEST_NO_OFFLOAD=1, video clone
stubbed with VIDEO_CLONE_ROOT): run twice, second run identical; legal_check STOP 0 / WARN 0; no_video_dl --check PASS;
#read-41 plays the video in Thai and English at 400 px, share page OK, livestock 21 / water 21 pre videos still play from
/video-2/, existing share pages unchanged, 0 page errors.

STATUS: READY
