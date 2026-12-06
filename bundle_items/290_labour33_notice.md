# 290 labour33_notice (owner: "Site: Add Labour committee", 6 Dec 2569; asked by "Site: Update automatically three times a day")

Type: routine content (AUTO UPDATES), data only, no design change. The meeting is on Thu 17 Dec 2569. Self-contained: the
payload (payload.json + 4 files) is embedded at the end of the .sh as base64 tar.gz and unpacked to a temp folder at run time.
Run with HUB set as usual. Independent of bundle 71 (no Labour item there); based on hub origin/main 711b641d.

## Why
The Senate published the notice of Labour main meeting 33/2569: Thursday 17 Dec 2569, 13.00, ห้องประชุม 406–407 ชั้น 4
อาคารรัฐสภา. Notice "งดและนัดประชุม" ที่ สว (กมธ ๓) ๐๐๑๙/ว๑๒๒๘ dated 4 Dec 2569, ref 11324956, Rpublic=1 in the Senate data
fetched 6 Dec 2569 11:56 UTC. The notice says that at meeting 32 (3 Dec) the committee resolved to skip Thu 10 Dec and meet
next on 17 Dec. The fresh data has no other Labour change since 30 Nov (main or subcommittees; no summary of 32 yet).
Agenda: 1 chair's announcements; 2 adopting the minutes of 32/2569; 3.1 study of the same two bills (Senate rule 119):
ร่างพระราชบัญญัติจัดตั้งศาลแรงงานและวิธีพิจารณาคดีแรงงาน (ฉบับที่ ..) พ.ศ. .... (การพิจารณาพิพากษาคดีอาญาตามกฎหมายเกี่ยวกับ
แรงงาน) and ร่างพระราชบัญญัติวิธีพิจารณาคดีค้ามนุษย์ (ฉบับที่ ..) พ.ศ. ...., with representatives of สำนักงานศาลยุติธรรม,
สำนักงานอัยการสูงสุด, คณะกรรมการกฤษฎีกา and สภาทนายความ invited; 3.2 progress of the subcommittees; 4 other matters.

## What changes
- hub labour/2569/index.html: DATA gains meeting 33 exactly as a fresh build writes it (upcoming card, chair นายนิรุตติ สุทธินนท์
  ประธานคณะกรรมาธิการ as for every upcoming card, notice + agenda links, map). Every other meeting stays byte-identical (asserted),
  so live media and text are untouched. SHARE_V/SHARE_QR gain 33; EZ.cal gains 33 and drops 32 (already held), as a fresh build
  does; SUBS fetched dates 2026-12-06; UPDATED 2026-12-06.
- hub labour/2569/meetings.json: gains meeting 33.
- New files: labour/2569/cal/33.ics, s/33.html, img/s/33-36d5c3b5.jpg (share card), img/s/qr-33.svg.
- labour/2569/i18n-en.json: ADD-ONLY, 8 English lines (headline, summary, share line, December date lines, "Latest news ·
  Labour"). Home i18n-en.json: ADD-ONLY 1 line (the headline).
- Follows in run_bundle with no extra step: the home Labour card shows meeting 33 (hub_snap_sync "1 updated: labour 2569");
  seo.py bundle: m/33.html new, m/32.html becomes "held, summary pending" with its "next" link to 33, sitemap.
- The pre-meeting video is item 291 (Labour video thread). If 291 runs first, its media on meeting 33 is kept.
- NOT touched: other meetings, media, CAPS, audio/, alerts feed (the auto-update thread writes it).
- Committee sources: years/2569/pdf/33_notice.pdf and txt/33_notice.txt saved in committees/labour (the engine reads the time
  from it); content/2569.py M[33], build/doc_sizes.json (11324956: 121268) and build/raw_all.json updated in the shared folder
  (md5-checked).

## Wording and legal
- Written from the notice only, in its own words (bill titles, agency names). Neutral, no judgment. No contact details and no
  signatory name (the notice carries a phone number and the assistant secretary's name; the script asserts neither appears in
  the card, s/33.html or cal/33.ics).
- legal_check.py text on all new Thai and English text plus s/33.html and cal/33.ics: STOP 0, WARN 0.

## Tests (6 Dec 2569, fresh worktrees: hub origin/main 711b641d; archive-2569 a9cacab, 2567 3d210b9, 2568 3cd7387)
- Clean run: "changed 4 files" + 4 new files; repeat run: "changed 0 files" (idempotent).
- run_bundle post-steps on the copies: committee_symbols --refresh-hub "already right"; hub_snap_sync "1 updated: labour 2569";
  seo.py bundle: new m/33.html, m/32.html "held, summary pending" + next link, sitemap (the other committees' m/ pages it
  touched are date drift that happens without this item).
- footer_only PASS (7,791 pages), no_name PASS, data_match PASS (223 pages, 0 differences), hub_snap_sync --check PASS,
  no_video_dl PASS, seo --check PASS.
- Phone (iPhone 13), Thai and English: #read-33 opens as an upcoming meeting ("อีก 10 วัน" / "In 10 days"), notice link
  "PDF 118 KB", calendar links (cal/33.ics and Google), English text complete; s/33.html opens; no page errors, no 404s,
  nothing wider than 390 px.
- English crawl of labour/2569/index.html: every new line has English; left: the page-title line (same as live) and one live news
  headline in the box (changes every few hours).
- Browser checks on the copies: timeline_check PASS (223 pages, whole site); symbol_check PASS (home page, labour/2569/);
  ux_guard PASS (home page, labour/2569/, s/33.html); read_check on labour/2569/ opened 33 reading views, #read-33 clean; the
  only findings are 10 "file missing: /video-1|2/.../*.mp4" because the video-repo clones are not in this container (same files
  are live today; the item does not touch media). Please let the bundle's own site_check.sh --quick cover the whole site.

After live: tell thread "Site: Add Labour committee" (it tells the auto-update thread, which records the listen-button voice).

STATUS: READY
