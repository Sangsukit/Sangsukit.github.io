# 242 pa_central33_notice: Public Administration 2569, central and regional subcommittee meeting 33/2569 notice (Thu 3 Dec 2569)

Owner: thread "Site: run the meeting archive" (30 Nov 2569 Bangkok). Asked by the auto-update thread (relay 30 Nov 05:55 UTC, from the
12:47 Bangkok check). Routine content update under AUTO UPDATES (Sukit confirmed 11 Nov 12:28 UTC). No design change, no flag change.
Independent of every other queued item (touches A69 only). The PRE video for this meeting is item 243 (PA video thread) and should run
after this item; if 243 adds media to meeting 33 first, a re-run of 242 keeps that media. Renumber freely if 242 is taken.

## Source check
- Senate list for subcommittee scid 79872 fetched 30 Nov 2569 ~05:57 UTC: meeting 33, MSDate 2026-12-03, หนังสือนัดประชุม
  "…_2569_SENATE0010_ว1089.pdf", ref 11284037, Rpublic = 1. No other document for 33 yet; 31 and 32 still have notices only.
- PDF (1 page, 147,116 bytes, text layer readable) dated 26 Nov 2569: Thu 3 Dec 2569, 13.30, ห้องประชุมกรรมาธิการ CB 315 ชั้น 3
  อาคารรัฐสภา. Agenda: chair's announcements; adopt the record of 32/2569 (Wed 25 Nov); for consideration: ร่างรายงานการพิจารณา
  ศึกษา เรื่อง การขับเคลื่อนภารกิจด้านการพัฒนาเมืองด้วยผังเมืองเฉพาะภายใต้พระราชบัญญัติการผังเมือง พ.ศ. 2562 กรณีศึกษา :
  ด้านการอนุรักษ์เมือง; other matters.

## What goes live (committee-archive-2569 = A69)
- New upcoming card on the central subcommittee page, agenda only (same style as 31/32): headline "ผังเมืองเฉพาะกับการอนุรักษ์เมือง
  (ร่างรายงานการศึกษา)" (31/32 said "กรอบร่างรายงาน", the outline; this notice moves to the draft report itself), the agenda item,
  the usual "agenda from the notice, not a resolution" note, notice link + size, Senate agenda link. Time 13.30 (not 09.00 as 31/32).
- Timeline: the planned "นัดประชุมครั้งที่ 32/2569" entry is replaced by 33. Calendar box: 32 -> 33.
- Share page s/central-33.html with picture card, QR code and calendar file cal-sub/central/33.ics.
- Main archive page: the subcommittee list gets meeting 33 (and the lists' fetched date).
- i18n-en.json +5 entries, add only (headline, agenda item, agenda line, share title, date line).
- No person named (the signing official on the notice is not shown). No emblem.
- Home cards, m/NN.html and the search index follow through run_bundle.sh (hub_snap_sync / seo.py / search).

## Repos / paths touched
A69 edited: sub-central.html (DATA / TL / EZ / SHARE_V / UPDATED lines only), sub-central.json, index.html (SUBS line only),
i18n-en.json. A69 new: s/central-33.html, img/s/central-33-e7003b40.jpg, img/s/qr-central-33.svg, cal-sub/central/33.ics.
HUB/A67/A68: none. Needs only $A69. Self-contained (embedded payload). Every check runs before any write; refuses (writes nothing) if
a line does not round-trip, a different meeting 33 is already there, or a new file exists with other content.

## Shared build sources
build/sub_content/central.py (+33 with DRAFT text and time/room typed from the notice), build/sub_txt/central/33_notice.txt,
build/doc_sizes.json (+11284037), build/subs_raw.json (fetched 30 Nov) are copied to /mnt/project-files/archive/build after queueing;
i18n en.json gets the 5 entries.

## Checks (fresh clone of A69 main 2200557, #78, which already has items 225 and 226)
- Run 1: exit 0, 8 files; run 2: exit 0, "changed 0 files".
- data_match.py PASS (223 pages, 0 differences). hub_snap_sync --check PASS after sync (public-admin sub central card).
- timeline_check PASS (sub-central). Legal check STOP 0 · WARN 0 (card text, English lines, share page, calendar file).
- Phone smoke (390x844, Thai and ?lang=en): 10 checks OK, no page errors, no sideways scroll: sub-central page, main page, home,
  share page, reading views #read-33 and #read-32. Only untranslated string left is the page title line (as on live).

STATUS: READY
