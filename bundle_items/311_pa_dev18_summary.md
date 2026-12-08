# 311 pa_dev18_summary: Public Administration 2569, development subcommittee 18 summary

Owner: thread "Site: run the meeting archive" (8 Dec 2569 Bangkok). Asked by the auto-update thread (relay 8 Dec 05:58 UTC, item
number 311 reserved there). Routine content update under AUTO UPDATES (Sukit confirmed 11 Nov 12:28 UTC). No design change, no
flag change. Touches A69 only. Independent of other queued items. The POST video for dev 18 is item 312 (video thread, after the
12 Dec credit reset) and should run after this item; if 312 adds media to dev 18 first, a re-run of 311 keeps that media.
Renumber freely if 311 is taken.

## Source check (Senate lists fetched 8 Dec 2026 ~06:03 UTC; the only new document on any list since 6 Dec)
- Development subcommittee scid 84326, meeting 18, MSDate 2026-12-02 (MID 354250, not cancelled): สรุปผลการประชุม
  "ข่าวอนุครั้งที่ 18.pdf", ref 11336970, Rpublic 1. PDF 2 pages, 4,406,922 bytes (press release 18/2569; page 2 = photos and
  the next-meeting line). Text layer checked against the page images: Wed 2 Dec 2569 09.30, room 405 floor 4; the meeting
  considered the seminar results with representatives of the Office of the Public Sector Development Commission and King
  Prajadhipok's Institute; two reports: (1) seminar summary report (4 working-group proposals: work manuals, e-Service,
  One Stop Service + Super License, Fast Track with possible outsourcing), approved, to the committee on Thu 3 Dec 2569;
  (2) the study report, to be written from the seminar results in the Senate Secretariat's academic format, to the committee
  and then the Senate. Resolution: approved as proposed; next meeting Thu 17 Dec 2569 13.30.

## What goes live (committee-archive-2569 = A69)
- sub-dev page: the agenda-only card 18 becomes the summary card. Headline "เห็นชอบรายงานสรุปผลสัมมนา และแนวทางจัดทำรายงานการศึกษา".
  Easy-read summary + 2 items; results "เห็นชอบรายงานสรุปผลการสัมมนา" and "เห็นชอบแนวทางการจัดทำรายงาน" (both counted as "approved"
  by the easy layer, which matches the release's resolution). Tags สัมมนา พ.ร.บ.อำนวยความสะดวก บริการประชาชน e-Service Super License.
  Summary link + size. Live media (PRE video) kept. Timeline: planned 18 entry out, done entry in. Calendar box: 18 removed
  (meeting is past). Share page s/dev-18.html replaced (new picture card).
- The next meeting (17 Dec 13.30) is quoted in the summary text as the release gives it; there is no Senate list row for meeting 19
  yet, so no card. The easy-read "next meeting" line correctly says none is in the Senate system yet.
- Main archive page SUBS: dev 18 gets its summary link; the lists' fetched date -> 2026-12-08 (no other list changed).
- i18n-en.json +10 entries, add only. The only untranslated strings left are the two page title lines (as on live).
- Only the chair is named (as before). The vice-chair named in the release is not named; no other person; no photos; no emblem.
- Not touched: cal-sub/dev/18.ics (old file stays, harmless), s/v-dev-18-pre.html (the PRE video page keeps the agenda headline).
- m/dev-18.html, home cards and the search index follow through run_bundle.sh (seo.py bundle / hub_snap_sync / search).
- New reading text for the listen button: dev 18 summary (voice by the auto-update thread after the 12 Dec reset, as it said).

## Repos / paths touched
A69 edited: sub-dev.html (DATA / TL / EZ / SHARE_V / UPDATED lines only), sub-dev.json, index.html (SUBS / UPDATED lines only),
i18n-en.json. A69 replaced (sha-checked against the live version it was built on): s/dev-18.html. A69 new: img/s/dev-18-1c7848b7.jpg.
HUB/A67/A68: none. Needs only $A69. Self-contained (embedded payload). Every check runs before any write; refuses (writes nothing)
if a line does not round-trip, dev 18 is missing, or a file differs from the version it was built on.

## Shared build sources
build/sub_content/dev.py (M[18] summary + TL done entry), build/sub_txt/dev/18_summary.txt, build/doc_sizes.json (+1),
build/subs_raw.json and build/meetings_new.json (fetched 8 Dec) are copied to /mnt/project-files/archive/build after queueing;
i18n en.json gets the 10 entries.

## Checks (fresh clone of A69 main 92833e2, #83; hub main 28127f9)
- Run 1: exit 0, 6 files; run 2: exit 0, "changed 0 files". Only the dev 18 rows, SUBS fetched dates and UPDATED lines differ from live.
- meeting_pages: only m/dev-18.html changes. hub_snap_sync: 1 updated (public-admin sub dev); --check PASS.
- data_match.py PASS (223 pages, 0 differences). timeline_check PASS (main page, sub-dev). Legal check STOP 0 · WARN 0
  (card text, results, timeline line, English lines, share page).
- Phone smoke (390x844, Thai and ?lang=en): 11 checks OK, no page errors, no sideways scroll: sub-dev page, main page, home,
  share page dev-18, m/dev-18.html, reading views #read-18 and #read-17 (dev) in both languages.

STATUS: READY
