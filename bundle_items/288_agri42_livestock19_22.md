# Item 288: Agriculture main 42 upcoming card, main 41 held, livestock subcommittee 19-22 papers and summaries

Thread: "Site: Build Agriculture committee archive", 6 Dec 2569. Number given by "Site: Update automatically three times a day".
Depends on: nothing new (items 244/245/263 are live). Touches agriculture/2569 only.

What it does:
- main 42 (Mon 14 Dec 2569, 15.00, CA 331 ชั้น 3): upcoming card from notice ว๑๐๙๔ (ref 11325417): 5.1 hardship of sugarcane farmers
  (the Permanent Secretary of Industry as chair of the Cane and Sugar Board and the presidents of the two national cane planter
  bodies invited, by position only, no personal names), 5.2 draft study report on sustainably eliminating rabies; calendar file
  cal/42.ics; no next-meeting date.
- main 41 (30 Nov): "upcoming" flag cleared; now a held meeting with its agenda (agenda_only, nobody named as presiding), summary
  still pending from the Senate. Its PRE video stays (live "media" kept).
- livestock 22 (2 Dec): easy-read summary from newsletter 22/2569 (image, ref 11315682, read by eye; chair named as the newsletter
  states) + agenda link (ref 11315681). PRE video kept.
- livestock 21 (25 Nov): easy-read summary from newsletter 21/2569 (image, ref 11315691). PRE video kept.
- livestock 20 (18 Nov): notice link added (ref 11156901). livestock 19 (10 Nov): notice (ref 11118067) + agenda (ref 11315710)
  links added. (The 19 agenda PDF prints "วันอังคารที่ ๔ พฤศจิกายน", a typo in the document; the card keeps 10 Nov per the
  Senate list and the notice.)
- 15 new English lines (i18n_add.json); also merged into archive/i18n/en.json.
All 7 documents are Rpublic=1 and MSYear 2569.

Tested 6 Dec 2569 on a fresh worktree of origin/main 711b641d: run twice, second run identical; legal_check STOP 0 / WARN 0;
#read-42 (Thai + English), #read-41, livestock #read-22 and #read-21 (English) render at 400 px; 41, livestock 19-22 videos still
point at /video-1 or /video-2; share page s/42.html OK; 0 page errors.

STATUS: READY
