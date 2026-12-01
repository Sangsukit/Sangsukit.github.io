# Item 263: Agriculture network subcommittee 11 + 12 POST-meeting videos (21 Oct 2569 and 4 Nov 2569)

Thread: "Site: Build Agriculture committee archive", 1 Dec 2569. Number given by "Site: Update automatically three times a day".
Depends on: nothing new (the network 11 and 12 summaries are already live, item 229 / bundle 64).

What it does (agriculture/2569 only):
- copies sub-network-v11.mp4 (2:36) and sub-network-v12.mp4 (2:46) (1080x1920, Thai voice + English subtitles burned in,
  one version), their .th.vtt files and poster-sub-network-11.jpg / -12.jpg from this item's _files folder (ITEM_FILES);
- sets only the "media" field of network meetings 11 (2026-10-21) and 12 (2026-11-04) in the DATA line of
  sub-network.html and in sub-network.json, adds the Thai caption tracks (CAPS keys network-11, network-12),
  kind="post", label "วิดีโอสรุปผลการประชุม";
- makes the share pages s/v-network-11.html and s/v-network-12.html + cards img/v/network-1x-*.jpg (video_share.py
  CARD_BIG=1), runs no_video_dl and seo.py apply; share pages that are already live are restored byte for byte;
- moves the mp4s to the video repos (video_offload.py) and refuses to finish if an mp4 stays on the main site.
  Push + merge the video repo BEFORE the main site.

Source of the videos: thread "Videos: Agriculture committee meetings", branch claude/project-thread-uf9igb, commit e45b331e,
folders bundle_items/drop_agri_network11post/ (master md5 500c71db) and drop_agri_network12post/ (master md5 e7574eab);
both LEGAL_SUMMARY files STOP 0. Facts from the published subcommittee summaries; chair นายชูชีพ เอื้อการณ์.

Tested 1 Dec 2569 on a fresh worktree of origin/main fb56dee1 (I97_TEST_NO_OFFLOAD=1, VIDEO_CLONE_ROOT stub): run twice,
second run identical; changes only sub-network.html/.json plus new posters, vtt, 2 share pages and 2 cards;
legal_check STOP 0 / WARN 0; no_video_dl --check PASS; #read-11 and #read-12 play the videos in Thai and English at
400 px, labelled "หลังการประชุม" / "After the meeting"; share page OK; livestock 21 and main 41 videos still play from
/video-2/; 0 page errors. Run from the branch copy (media files change md5 when written to the shared folder).

STATUS: READY
