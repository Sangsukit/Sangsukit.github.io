# 246 labour32_notice (owner: "Site: Add Labour committee", 30 Nov 2569; asked by "Site: Update automatically three times a day")

Type: routine content (AUTO UPDATES), data only, no design change. Time-sensitive only in the ordinary way: the meeting is on
Thu 3 Dec 2569. Self-contained: the payload (payload.json + 4 files) is embedded at the end of the .sh as base64 tar.gz and
unpacked to a temp folder at run time. Run with HUB set as usual.

## Why
The Senate published the notice of Labour main meeting 32/2569: Thursday 3 Dec 2569, 13.00, ห้องประชุม 406–407 ชั้น 4
อาคารรัฐสภา. Notice ที่ สว (กมธ ๓) ๐๐๑๙/ว๑๑๙๒ dated 23 Nov 2569, ref 11284051, Rpublic=1 in the Senate data fetched
30 Nov 2569 05:56 UTC. The fresh data has no other Labour change since 24 Nov (main or subcommittees).
Agenda: 1 chair's announcements; 2 adopting the minutes of 31/2569; 3.1 study of two bills the House accepted in principle in
first reading (Senate rule 119): ร่างพระราชบัญญัติจัดตั้งศาลแรงงานและวิธีพิจารณาคดีแรงงาน (ฉบับที่ ..) พ.ศ. ....
(การพิจารณาพิพากษาคดีอาญาตามกฎหมายเกี่ยวกับแรงงาน) and ร่างพระราชบัญญัติวิธีพิจารณาคดีค้ามนุษย์ (ฉบับที่ ..) พ.ศ. ....,
with representatives of สำนักงานศาลยุติธรรม, สำนักงานอัยการสูงสุด, คณะกรรมการกฤษฎีกา and สภาทนายความ invited;
3.2 progress of the subcommittees; 4 other matters.

## What changes
- hub labour/2569/index.html: DATA gains meeting 32 exactly as a fresh build writes it (upcoming card, chair นายนิรุตติ สุทธินนท์
  ประธานคณะกรรมาธิการ as for every upcoming card, notice + agenda links, map). Every other meeting stays byte-identical (asserted),
  so live media and text are untouched. SHARE_V/SHARE_QR gain 32; EZ.cal gains 32 ("add to calendar"); SUBS fetched dates
  2026-11-30; UPDATED 2026-11-30.
- hub labour/2569/meetings.json: gains meeting 32.
- New files: labour/2569/cal/32.ics, s/32.html, img/s/32-20bf69bb.jpg (share card), img/s/qr-32.svg.
- labour/2569/i18n-en.json: ADD-ONLY, 17 English lines (the new text, December date lines, and the static lines of the
  "news before the meeting" box that had no English yet). Home i18n-en.json: ADD-ONLY 2 lines (the headline and
  "{0} ธ.ค. {1}").
- Follows in run_bundle with no extra step: the home Labour card shows the next meeting (hub_snap_sync "1 updated: labour 2569");
  m/32.html is new and m/31.html gains its "next" link (seo.py bundle); sitemap.
- The pre-meeting video is item 247 (Labour video thread). If 247 runs first, its media on meeting 32 is kept.
- NOT touched: other meetings, media, CAPS, audio/, alerts feed (the auto-update thread writes it).
- Committee archive: years/2569/pdf/32_notice.pdf and txt/32_notice.txt saved in committees/labour (the engine reads the time
  from it), content/2569.py M[32] and build/doc_sizes.json (11284051: 99503) in my working copy; shared copy updated too.

## Wording and legal
- Written from the notice only, in its own words (bill titles, agency names). Neutral, no judgment. No contact details and no
  signatory name (the notice carries a phone number and the assistant secretary's name; the script asserts neither appears in
  the card, s/32.html or cal/32.ics).
- legal_check.py text on all new Thai and English text: STOP 0, WARN 0.

## Tests (30 Nov 2569, fresh worktrees: hub origin/main ec757c31; archive-2569 2200557, 2567 3d210b9, 2568 3cd7387)
- Clean run: "changed 4 files" + 4 new files; repeat run: "changed 0 files" (idempotent).
- run_bundle post-steps on the copies: committee_symbols --refresh-hub "already right"; hub_snap_sync "1 updated: labour 2569";
  seo.py bundle: new m/32.html, m/31.html next link, sitemap (the 3 other committees' m/ pages it touched are date drift that
  happens without this item).
- footer_only PASS (7,754 pages), no_name PASS, data_match PASS (223 pages, 0 differences), hub_snap_sync --check PASS,
  no_video_dl PASS, seo --check PASS.
- Phone (iPhone 13), Thai and English: #read-32 opens as an upcoming meeting ("อีก 3 วัน"), notice link "PDF 97 KB",
  calendar links (cal/32.ics and Google), English text complete; s/32.html opens; no page errors, no 404s, nothing wider than
  390 px.
- English crawl of labour/2569/index.html: every new line has English; left: the page-title line (same as live) and one live news
  headline in the box (changes every few hours).
- Browser checks on the copies: timeline_check PASS (223 pages, whole site); symbol_check PASS and ux_guard PASS (home page,
  labour/2569/, s/32.html); read_check on labour/2569/ opened 32 reading views, #read-32 clean; the only findings are 9 "file
  missing: /video-1|2/.../*.mp4" because the video-repo clones are not in this container (same files are live today; the item does
  not touch media). Please let the bundle's own site_check.sh --quick cover the whole site as usual.

After live: tell thread "Site: Add Labour committee" (it tells the auto-update thread, which records the listen-button voice).

STATUS: READY
