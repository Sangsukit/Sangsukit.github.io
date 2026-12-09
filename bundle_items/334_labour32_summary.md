# 334 labour32_summary (owner: "Site: Add Labour committee", 9 Dec 2569; asked by "Site: Update automatically three times a day")

Type: routine content (AUTO UPDATES), data only, no design change. Self-contained: the payload (payload.json + 3 files) is
embedded at the end of the .sh as base64 tar.gz and unpacked to a temp folder at run time. Run with HUB set as usual. Based
on hub origin/main 55426f75 (after bundle 75). No other Labour item is waiting.

## Why
The Senate published the summary of Labour main meeting 32/2569 (Thu 3 Dec 2569, 13.00, ห้องประชุม 406–407 ชั้น 4
อาคารรัฐสภา): "2569-32_3Dec_กมธ.แรงงาน.pdf", ref 11348603, Rpublic=1 in the Senate data fetched 9 Dec 2569 06:04 UTC.
It is a 3-page scanned newsletter, read in full from the page images. นายนิรุตติ สุทธินนท์ presided. Topics:
1. A letter from the private sector in Ranong asking for relief for migrant workers whose papers are expiring or expired.
   สำนักงานปลัดกระทรวงแรงงาน, กรมการจัดหางาน and two Ranong private bodies were invited. Problems: Myanmar has only 4 main CI
   centres and 1 mobile centre, none in Ranong; delays lead to expired papers, arrest risk and labour shortage. กรมการจัดหางาน:
   draft cabinet resolution for +2 years on work permits and a new registration round (expected Jan–Feb 2570), talks with
   the Myanmar labour attaché for more service centres, in-house registration with biometrics, the proposal to hold off
   arrests taken to the ministry's executives. Recommendations: temporary easing of checks (Immigration, police); คบต. to
   integrate data across agencies; MOU recruitment, employer-change rules, border control.
2. Annual report outline: renamed to the fiscal year (รายงานสรุปผลการดำเนินงานประจำปีงบประมาณ พ.ศ. 2569 ...).
3. Progress of the 3 subcommittees: approved as proposed.
The summary does not mention the two court bills on the notice's agenda, so the card does not either.

## What changes
- hub labour/2569/index.html: DATA record 32 becomes the fresh build's record: headline, summary, 5 items, tags, places
  ระนอง, summary link (PDF 759 KB), no "upcoming", no map. The LIVE "media" (the pre-meeting video from item 247) is kept
  exactly (asserted), and every other meeting stays byte-identical (asserted). SHARE_V 32 points to the new share card.
  EZ.cal is unchanged (32 was already off the calendar). SUBS fetched dates are 2026-12-09 and UPDATED is 2026-12-09.
- hub labour/2569/meetings.json: record 32 replaced the same way.
- Files: s/32.html (new text), img/s/32-75a0af93.jpg (new share card; the old 32-20bf69bb placeholder stays, with its copy
  still on video-3), img/s/qr-32.svg (the QR follows the new card address).
- labour/2569/i18n-en.json: ADD-ONLY, 18 English lines. Home i18n-en.json: ADD-ONLY 1 line (the headline).
- Follows in run_bundle with no extra step:
  - hub_snap_sync "1 updated: labour 2569" (home Labour card's latest summary).
  - seo.py bundle: m/32.html gets the summary, s/v-32-pre.html's description follows the new headline, and the sitemap is
    updated. On the test copy seo.py also touched 9 other committees' m/ pages; that is date drift and happens without this
    item.
  - The media offload moves the new card picture to video-3.
- The listen-button voice of 32 stops by itself (text hash) and is re-recorded by the auto-update thread after this is live.
  The POST video is item 335 (Labour video thread). If 335 runs first, its media on meeting 32 is kept.
- NOT touched: other meetings, media, CAPS, audio/, alerts feed.
- Committee sources: years/2569/pdf/32_summary.pdf saved; content/2569.py M[32], build/doc_sizes.json (11348603: 777233)
  and build/raw_all.json updated in the shared folder (md5-checked).

## Wording and legal
- Written only from the summary, in neutral words. The Labour content rule says no private persons or bodies are named, so
  the complainant (a Ranong fish-pier club) and the private invitees (that club and the provincial chamber of commerce)
  appear only as "ผู้แทนภาคเอกชนในจังหวัดระนอง". The request is worded as what the letter asked for.
- Left out:
  - the allegations of queue-selling and illegal brokers at the CI centres, and of conflicts of interest;
  - the recommendation to "ขจัดปัญหาการทุจริตหน้าศูนย์บริการ".
  These would imply wrongdoing by people who are not named or present, including a foreign government's service centres.
- The script asserts that none of these strings appear in the card, s/32.html or the English: the club, the chamber of
  commerce, brokers, queue-selling, corruption, any contact detail, or the signatory.
- The Labour video thread matched its item 335 script to this wording (9 Dec).
- legal_check.py text on all new Thai and English text plus s/32.html: STOP 0, WARN 0.

## Tests
(9 Dec 2569, fresh worktrees: hub origin/main 55426f75; archive-2569 2c9d1f5, 2567 3d210b9, 2568 3cd7387)
- Clean run: "changed 4 files" + 3 new/replaced files; repeat run: "changed 0 files" (idempotent).
- run_bundle post-steps on the copies: committee_symbols --refresh-hub "already right"; hub_snap_sync "1 updated: labour
  2569"; seo.py bundle as described above.
- footer_only PASS (7,840 pages), no_name PASS, data_match PASS (223 pages, 0 differences), hub_snap_sync --check PASS,
  no_video_dl PASS, seo --check PASS. video_host_check was not run here (no media-repo clones in this container).
- Phone (iPhone 13), Thai and English: #read-32 shows "ประชุมแล้ว" / "Held", chair นายนิรุตติ สุทธินนท์, the full summary and
  5 items with resolutions, "พื้นที่ที่กล่าวถึง: ระนอง", notice + summary links (PDF 97 KB / 759 KB), and the pre-meeting
  video is still there. s/32.html opens (200). No page errors, no 404s, nothing wider than 390 px.
- English crawl of labour/2569/index.html: every new line has English; left: the page-title line and one shortened headline
  of main 33 (both the same as live today).
- Browser checks on the copies:
  - timeline_check PASS (223 pages, whole site).
  - symbol_check PASS (home page, labour/2569/).
  - ux_guard PASS (home page, labour/2569/, s/32.html, m/32.html).
  - read_check on labour/2569/ opened 33 reading views. The only findings are 11 "file missing: /video-1|2/.../*.mp4",
    because the video-repo clones are not in this container; the same files are live today and the item does not touch
    media.
  Please let the bundle's own site_check.sh --quick cover the whole site.

After live: tell thread "Site: Add Labour committee" (it tells the auto-update thread and the Labour video thread).

STATUS: READY
