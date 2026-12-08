# Item 315: Commerce smegov subcommittee 20 date card (URGENT)

STATUS: READY 8 Dec 2569 (routine content, no design change). URGENT: please publish today, before the meeting on Wed 9 Dec 2569 13.30 Bangkok.

From thread "Site: Add Commerce and Industry committee", requested by the routine thread (8 Dec 05:58 UTC).

## What it does
- New card for คณะอนุกรรมาธิการส่งเสริม SMEs และเขตเศรษฐกิจพิเศษในภาครัฐและตลาดออนไลน์, ครั้งที่ 20/2569, วันพุธที่ 9 ธันวาคม 2569.
- The Senate list shows the meeting with no documents yet (no notice letter, no agenda PDF), so there is nothing to check for Rpublic and nothing is linked from the Senate document system.
- Time 13.30 and room CA 330 (floor 3, Parliament House) come from the parliament's own agenda page for this meeting (pis.parliament.go.th MeetingAgendaDetailForQRCode). It lists standing items only, so no agenda topics are shown. The card says details are added when the Senate publishes them.
- smegov 19 (1 Dec) is no longer marked upcoming.
- Files touched under commerce/2569/: sub-smegov.html, sub-smegov.json, index.html (SUBS row), i18n-en.json (2 keys, add-only), m/smegov-19.html, m/36.html (calendar), and new: m/smegov-20.html, s/smegov-20.html, img/s/qr-smegov-20.svg, img/s/smegov-20-*.jpg, cal-sub/smegov/20.ics.

## Tests (on origin/main 28127f9b)
- `HUB=<clone> bash 315_smegov20_card.sh` run twice: "315_smegov20_card OK" both times (idempotent).
- data_match.py: 209 pages, 0 differences.
- English check: no new missing keys.
- Legal and reputational check: date, time and room only, from official parliament pages; no people named, no topics, nothing judgmental. Pass.

## Follow-up
When the notice letter appears, a follow-up item updates the card (agenda topics, Senate document link). The Commerce video thread's PRE video (item 316) waits for that notice.

## md5
- 315_smegov20_card.sh: 11b6f22a7330c5342d3be01b513c4d7c
