# 284 pa_m40_notice_dis12_summary: Public Administration 2569, main 40 notice + main 38 minutes + disaster sub 12 summary

Owner: thread "Site: run the meeting archive" (7 Dec 2569 Bangkok). Asked by the auto-update thread (relay 6 Dec 11:55 UTC, item
number 284 reserved there). Routine content update under AUTO UPDATES (Sukit confirmed 11 Nov 12:28 UTC). No design change, no
flag change. Touches A69 only. Independent of the other queued items; run after bundle 71 as the auto-update thread asked.
The PRE video for main 40 and the POST video for disaster 12 are item 285 (PA/Mil video thread) and should run after this item;
if 285 adds media to these meetings first, a re-run of 284 keeps that media. Renumber freely if 284 is taken.

## Source check (Senate lists fetched 6 Dec 2026 ~11:57 UTC; the only new documents since the 30 Nov lists)
- Main cid 79731, meeting 40, MSDate 2026-12-17: หนังสือนัดประชุม "..._2569_SENATE0010_ว1107.pdf", ref 11315880, Rpublic 1.
  PDF 1 page, 174,586 bytes, text layer: letter dated 3 Dec 2569; Thu 17 Dec 2569, 09.30, ห้องประชุมกรรมาธิการ CA 326 ชั้น 3
  อาคารรัฐสภา; agenda: chair's announcements; adopt the record of 39/2569 (Thu 3 Dec 2569); 3.1 subcommittee results; 3.2 matters
  from the Senate President / Senate affairs committee / standing committees / public complaints; 3.3 matters within the
  committee's duties; 4 other matters (next meeting).
- Main meeting 38, MSDate 2026-11-25: บันทึกการประชุม "ครั้งที่ 38.pdf", ref 11324359, Rpublic 1. 20-page scan; page 1 checked
  (ครั้งที่ ๓๘/๒๕๖๙ วันพุธที่ ๒๕ พ.ย. ๒๕๖๙ เวลา ๑๓.๐๐ CA 426). cl.104: link only, nothing copied from the minutes.
- Disaster sub scid 84408, meeting 12, MSDate 2026-11-26: สรุปผลการประชุม "ครั้งที่ 12-69.pdf", ref 11324968, Rpublic 1.
  PDF 2 pages, 10,426,283 bytes (press release 12/2569): Thu 26 Nov 2569 13.30, CA 427 floor 4; invited สสน., สทนช.,
  กรมชลประทาน, ปภ.; four points (forecasting and warning, data integration through กอนช., reservoir management and rainfall
  thresholds, incident command and Hat Yai lessons). It records what the agencies explained and proposed; no committee resolution.

## What goes live (committee-archive-2569 = A69)
- Main page: new upcoming card 40, agenda only, same shape and wording as 39 ("(กำลังจะประชุม) รับรองบันทึกครั้งที่ 39 ผลงาน
  คณะอนุฯ และเรื่องร้องเรียนจากประชาชน"), time 09.30 and room CA 326 floor 3 from the notice, notice link + size, Senate agenda
  page link. Timeline: planned entry 39 replaced by 40. Calendar box 39 -> 40 (cal/40.ics). Share page s/40.html + picture card + QR.
- Main 38: minutes link added before the agenda link (link only). Card text unchanged.
- Disaster 12: the agenda-only card becomes the summary card. Headline kept ("ระบบบัญชาการและการบูรณาการการบริหารจัดการอุทกภัย").
  Easy-read summary + 4 items, one per agency, each saying what that agency explained and proposed; the result line is only
  "รับฟังข้อมูลและแลกเปลี่ยนความคิดเห็น" (no keyword the easy layer would count as a decision). Tags ภัยพิบัติ อุทกภัย
  บริหารจัดการน้ำ ระบบเตือนภัย; place สงขลา. Summary link + size. Live media (PRE video) kept. Timeline: planned 12 entry out,
  done entry in. Calendar box: 12 removed (meeting is past). Share page s/disaster-12.html replaced (new picture card).
- Main archive page SUBS: disaster 12 gets its summary link; the lists' fetched date -> 2026-12-06.
- i18n-en.json +13 entries, add only.
- Only the two chairs are named (as before). No other person, no complainant, no signing official. No emblem.
- Meeting 39 (Thu 3 Dec) has no published summary yet; its card is left as it is (as 37 was in item 164). Until its summary
  arrives, the small "นัดถัดไป" line in the stats box still picks 39 (earliest card marked upcoming); the status ribbons already
  show 39 as held, waiting for its summary.
- Home cards, m/NN.html and the search index follow through run_bundle.sh (hub_snap_sync / seo.py / search).
- New reading text for the listen button: disaster 12 summary (voice by the auto-update thread, as usual).

## Repos / paths touched
A69 edited: index.html (DATA / TL / EZ / SHARE_V / SUBS / UPDATED lines only), meetings.json, sub-disaster.html (DATA / TL / EZ /
SHARE_V / UPDATED lines only), sub-disaster.json, i18n-en.json. A69 replaced (sha-checked against the live version it was built
on): s/disaster-12.html. A69 new: s/40.html, img/s/40-bba1e131.jpg, img/s/qr-40.svg, cal/40.ics, img/s/disaster-12-8be707bd.jpg.
HUB/A67/A68: none. Needs only $A69. Self-contained (embedded payload). Every check runs before any write; refuses (writes nothing)
if a line does not round-trip, a different meeting 40 is already there, 38 already has other minutes, or a file differs.

## Shared build sources
build/content_37_40.py (+M[40]), build/timeline.py (39 plan -> 40 plan), build/sub_content/disaster.py (M[12] summary + TL done
entry), build/txt/40_notice.txt, build/sub_txt/disaster/12_summary.txt, build/doc_sizes.json (+3), build/meetings_new.json and
build/subs_raw.json (fetched 6 Dec) are copied to /mnt/project-files/archive/build after queueing; i18n en.json gets the 13 entries.

## Checks (fresh clone of A69 main a9cacab, #81)
- Run 1: exit 0, 11 files; run 2: exit 0, "changed 0 files".
- data_match.py PASS (223 pages, 0 differences). hub_snap_sync --check PASS after sync (public-admin 2569 card, disaster sub card).
- timeline_check PASS (main page, sub-disaster). Legal check STOP 0 · WARN 0 (card text, English lines, share pages, calendar file).
- Phone smoke (390x844, Thai and ?lang=en): 15 checks OK, no page errors, no sideways scroll: sub-disaster page, main page, home,
  share pages 40 and disaster-12, reading views #read-12 (disaster), #read-40, #read-38, #read-39. Only untranslated strings left
  are the two page title lines (as on live).

STATUS: READY
