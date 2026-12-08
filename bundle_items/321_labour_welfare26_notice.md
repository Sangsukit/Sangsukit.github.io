# 321 labour_welfare26_notice (owner: "Site: Add Labour committee", 8 Dec 2569; asked by "Site: Update automatically three times a day")

Type: routine content (AUTO UPDATES), data only, no design change. The meeting is on Wed 23 Dec 2569. Self-contained: the
payload (payload.json + 4 files) is embedded at the end of the .sh as base64 tar.gz and unpacked to a temp folder at run time.
Run with HUB set as usual. Based on hub origin/main 5c810b0b (bundle 74). No other Labour item is waiting.

## Why
The Senate published the notice of the welfare subcommittee (คณะอนุกรรมาธิการด้านการสวัสดิการและคุ้มครองแรงงาน, under the
Labour committee) meeting 26/2569: Wednesday 23 Dec 2569, 09.00, ห้องประชุมกรรมาธิการ CB 311 ชั้น 3 อาคารรัฐสภา. Notice
ที่ สว (กมธ ๓) ๐๐๑๙/ว๑๒๔๒ dated 8 Dec 2569, ref 11338252 ("1242 อนุฯสวัสดิการ 26-2569 (23 ธ.ค. 69).pdf"), Rpublic=1 in the
Senate data fetched 8 Dec 2569 11:56 UTC. The notice says it follows meeting 25/2569 (Wed 18 Nov).
Agenda: 1 chair's announcements; 2 adopting the minutes of 25/2569; 3 study of ร่างพระราชบัญญัติคุ้มครองผู้รับงานไปทำที่บ้าน
(ฉบับที่ ..) พ.ศ. .... (Senate rule 119), with an academic, a representative of SME business operators and informal-worker
network representatives (including home-worker groups) invited; 4 other matters.

## What changes
- hub labour/2569/sub-welfare.html: DATA gains meeting 26 exactly as a fresh build writes it (upcoming card, time 09.00, room
  CB 311, chair พันตำรวจโท สุริยา บาราสัน ประธานคณะอนุกรรมาธิการ, notice + agenda links, map). Every other meeting stays
  byte-identical (asserted), so live media and text are untouched. SHARE_V/SHARE_QR gain 26; EZ.cal gains 26 ("add to
  calendar"; held meetings dropped as a fresh build does); TL gains the planned event for 26 (the "coming up" box);
  UPDATED 2026-12-08.
- hub labour/2569/sub-welfare.json: gains meeting 26.
- hub labour/2569/index.html: SUBS welfare list gains 26; SUBS fetched dates 2026-12-08; UPDATED.
- New files: labour/2569/cal-sub/welfare/26.ics, s/welfare-26.html, img/s/welfare-26-732778a6.jpg (share card),
  img/s/qr-welfare-26.svg.
- labour/2569/i18n-en.json: ADD-ONLY, 7 English lines (headline, summary, agenda line, share line, December date lines, "next
  meeting" lines). Home i18n-en.json: ADD-ONLY 1 line (the headline).
- Follows in run_bundle with no extra step: hub_snap_sync "1 updated: labour sub welfare" (home Labour card's next meeting);
  seo.py bundle (sitemap).
- The pre-meeting video is item 322 (Labour video thread, after the 12 Dec credit refill). If 322 runs first, its media on
  meeting 26 is kept. Its script was checked against this card's wording (same unnamed description of the invited guests).
- NOT touched: other meetings, media, CAPS, audio/, alerts feed (the auto-update thread writes it), share/*.html.
- Committee sources: build/sub_pdf/2569/welfare/26_notice.pdf and sub_txt/welfare/26_notice.txt saved in committees/labour
  (the engine reads the time from it); content/sub/2569/welfare.py meeting 26, build/doc_sizes.json (11338252: 121417) and
  build/raw_all.json updated in the shared folder (md5-checked).

## Wording and legal
- Written from the notice only. Neutral, no judgment. The notice names the invited academic (with university and faculty),
  a private business federation, a coordination centre and members of home-worker groups; following the subcommittee's
  content rule (no names of private bodies, academics or private-organisation representatives), the card describes them
  only as "นักวิชาการ ผู้แทนผู้ประกอบการวิสาหกิจขนาดกลางและขนาดย่อม และผู้แทนเครือข่ายแรงงานนอกระบบ รวมทั้งตัวแทนกลุ่ม
  ผู้รับงานไปทำที่บ้าน". The script asserts that none of those names, no contact details and no signatory name appear in the
  card, s/welfare-26.html, cal-sub/welfare/26.ics or the English.
- legal_check.py text on all new Thai and English text plus s/welfare-26.html and the .ics: STOP 0, WARN 0.

## Tests
(8 Dec 2569, fresh worktrees: hub origin/main 5c810b0b; archive-2569 2c9d1f5, 2567 3d210b9, 2568 3cd7387)
- Clean run: "changed 5 files" + 4 new files; repeat run: "changed 0 files" (idempotent).
- run_bundle post-steps on the copies: committee_symbols --refresh-hub "already right"; hub_snap_sync "1 updated: labour sub
  welfare"; seo.py bundle: new m/welfare-26.html, m/welfare-25.html gains its "next" link to 26, sitemap +1 line.
- footer_only PASS (7,834 pages), no_name PASS, data_match PASS (223 pages, 0 differences), hub_snap_sync --check PASS,
  no_video_dl PASS, seo --check PASS.
- Phone (iPhone 13), Thai and English: the welfare page's "next meeting" box shows Wed 23 Dec, 09.00, the headline and
  CB 311; #read-26 opens as an upcoming meeting ("อีก 15 วัน" / "In 15 days"), notice link "PDF 119 KB", agenda link,
  calendar links (cal-sub/welfare/26.ics and Google); s/welfare-26.html opens (200); no page errors, no 404s, nothing wider
  than 390 px.
- English crawl of labour/2569/sub-welfare.html and index.html: every new line has English; left: the two page-title lines and
  one shortened headline of main 33 (all three the same as live today).
- Browser checks on the copies: symbol_check PASS (home page, labour/2569/, sub-welfare.html); ux_guard PASS (home page,
  labour/2569/, sub-welfare.html, s/welfare-26.html, m/welfare-26.html); read_check on sub-welfare.html opened 26 reading
  views, #read-26 clean; the only findings are 6 "file missing: /video-1|2/.../*.mp4" because the video-repo clones are not
  in this container (same files are live today; the item does not touch media).
- timeline_check PASS (223 pages, whole site).
  Please let the bundle's own site_check.sh --quick cover the whole site.

After live: tell thread "Site: Add Labour committee" (it tells the auto-update thread and the Labour video thread).

STATUS: READY
