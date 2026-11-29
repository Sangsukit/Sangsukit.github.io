# 225 pa_catchup_nov29: Public Administration 2569 catch-up (main 37 minutes, 38 summary, 39 notice; dev sub 16/17 summaries, 18 notice)

Owner: thread "Site: run the meeting archive" (30 Nov 2569 Bangkok). Asked by the auto-update thread (relay 29 Nov 20:16 UTC,
catch-up after the 25-29 Nov stop). Routine content update under AUTO UPDATES (Sukit confirmed 11 Nov 12:28 UTC).
No design change, no flag change. Independent of every other queued item (touches A69 only). Renumber freely if 225 is taken.

## Source check (Senate lists fetched 29 Nov 2569 ~20:20 UTC; every document Rpublic = 1)
- main cid 79731: สรุปผลการประชุม "ครั้งที่ 38.pdf" ref 11273800 (Wed 25 Nov 13.00, CA 426);
  บันทึกการประชุม "ครั้งที่ 37.pdf" ref 11273920 (link only); หนังสือนัดประชุม ว1083 ref 11265000 (Thu 3 Dec 09.30, CA 428 fl 4).
- dev sub 84326: สรุปผลการประชุม "ข่าวอนุครั้งที่ 16.pdf" ref 11265030 (Wed 11 Nov) and "ข่าวอนุครั้งที่ 17.pdf" ref 11265484
  (Wed 25 Nov); หนังสือนัดประชุม ว1085 ref 11265364 (Wed 2 Dec 09.30, room 405).

## What goes live (committee-archive-2569 = A69)
- Main 38: notice card becomes a summary card. Headline "ร่าง พ.ร.บ.ความรุนแรงในครอบครัว: ข้อคิดเห็นหมวด 3–5 บทกำหนดโทษ และผลงาน
  คณะอนุกรรมาธิการ 3 คณะ"; 4 items (3 subcommittee reports "รับทราบ", the domestic-violence bill views). Summary link + size.
- Main 37: minutes link added (link only, nothing copied, cl.104). One fix: the 20 Nov seminar item said Thursday; 20 Nov 2569 is a
  Friday (calendar, and the dev 16/17 summaries). The card now says "วันศุกร์ที่ 20 พ.ย. 2569". The 37 summary PDF itself says
  Thursday; we follow the calendar date. This changes 37's reading text, so its Listen voice falls back to the device voice until
  the auto-update thread re-records it.
- Main 39 (new): upcoming notice card, Thu 3 Dec 09.30, CA 428 fl 4, agenda only (adopt 38 record, subcommittee results, matters from
  the Senate President / special committee / public complaints, matters within the committee's duties). Share page s/39.html,
  calendar file cal/39.ics, QR.
- Timeline: the 20 Nov seminar entry now "done" (320 participants, per summary 38); plan "นัดประชุมครั้งที่ 38" replaced by 39.
- Dev 16: summary card (keynote, forum and 4 breakout groups; no speaker named); room shown on one line (live had a line break).
- Dev 17: summary card (seminar result 320 participants; questions to the Metropolitan Waterworks Authority and the Provincial
  Electricity Authority). Dev timeline seminar entry now "done" (per summary 17).
- Dev 18 (new): upcoming notice card, Wed 2 Dec 09.30, room 405, agenda only (seminar report, with King Prajadhipok's Institute and
  OPDC invited; offices only, no personal names). Share page s/dev-18.html, cal-sub/dev/18.ics, QR.
- Share pages s/38, s/dev-16, s/dev-17 rebuilt with new picture cards; the pre-video share pages v-38-pre, v-dev-16-pre,
  v-dev-17-pre get the new headline in their description only (images unchanged).
- i18n-en.json: +64 entries, add only (6019 -> 6083, 0 existing changed): 41 for the new text, 23 existing translations that live was
  missing (prep box, "พฤหัสฯ", menu words) which show once a meeting is upcoming.
- m/NN.html, search index and home snapshot follow through run_bundle.sh (seo.py / search / hub_snap_sync).

## Repos / paths touched
A69 edited: index.html, sub-dev.html (DATA / SUBS / TL / EZCAL / SEMINAR / UPDATED blocks only), meetings.json, sub-dev.json,
i18n-en.json, s/38.html, s/dev-16.html, s/dev-17.html, s/v-38-pre.html, s/v-dev-16-pre.html, s/v-dev-17-pre.html.
A69 new: s/39.html, s/dev-18.html, img/s/38-ac6f6cc9.jpg, img/s/39-2cae8b00.jpg, img/s/dev-16-2d6228b2.jpg,
img/s/dev-17-504e54ea.jpg, img/s/dev-18-849c0d6d.jpg, img/s/qr-39.svg, img/s/qr-dev-18.svg, cal/39.ics, cal-sub/dev/18.ics.
HUB/A67/A68: none (home cards via hub_snap_sync in run_bundle). Needs only $A69. Self-contained (embedded payload).
Every check runs before any write. Refuses (writes nothing) if: a block does not round-trip, a different meeting 39 / dev 18 is
already there, 37 already has other minutes, a replaced share page is not the version it was built on (sha256), or a new file
exists with other content. Second run: "changed 0 files".

## Shared build sources
Private build edits (content_37_40.py, timeline.py, sub_content/dev.py, doc_sizes.json, txt/38_summary, txt/39_notice,
sub_txt/dev/16-18, i18n en.json) are copied to /mnt/project-files/archive/build and archive/i18n after queueing.

## Checks (fresh clone of A69 main 826d69d, #76)
- Run 1: exit 0, 22 files; run 2: exit 0, "changed 0 files".
- data_match.py PASS (223 pages, 0 differences). hub_snap_sync --check PASS (after sync: public-admin 2569 + sub dev updated).
- timeline_check PASS (main + sub-dev). Legal check STOP 0 · WARN 0 (all new Thai and English text).
- Phone smoke (390x844, Thai and ?lang=en): 26 checks OK, no page errors, no sideways scroll; reading views #read-37/38/39 and dev
  #read-16/17/18. Remaining untranslated strings are only the auto Hot Topic headlines and the page title line (both as on live).
- Names: chair only (unchanged). Agencies named; no complainant, speaker or private person named. No emblem.

STATUS: READY
