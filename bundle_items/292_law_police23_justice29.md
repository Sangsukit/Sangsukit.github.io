# 292_law_police23_justice29

Owner: thread "Site: Add Law and Justice committee". Asked by the 3x-daily routine on 6 Dec 2569. It also covers 280 (justice 29 agenda), which is folded in, so there is no separate 280. **Deadline: live by about 23:00 UTC on 8 Dec.** Item 293 (police 23 PRE video, from the Law video thread) must run **after** this item.

**One self-contained file.** The payload is embedded in the .sh as base64 tar.gz.

## Senate list (fetched 6 Dec 2569, 11:56 UTC; all documents Rpublic=1)

- **Police sub 23, Wed 9 Dec 2569** (MID 354757). Notice ว1105 (ref 11323098): 10.00, ห้องประชุม 401 ชั้น 4 อาคารรัฐสภา.
  - The card shows the agenda only, not decisions: minutes of 22/2569, and a complaint about the business of a private operator, with the Commander of the Economic Crime Suppression Division (or a representative) invited.
  - **The business named in the notice is NOT named on the site** (rule: no private companies in complaints). It is written as a complaint with no finding. The asserts check that neither the name nor "บริษัท" appears.
  - Adds an upcoming card, a calendar file, a share page, a card image and a QR. The card is keyed n=23, date 2026-12-09, with no media, which is what item 293 expects.
- **Justice sub 29, Tue 1 Dec 2569 (held)** (MID 354248). Agenda document "ระเบียบวาระ 29-69 (1ธ.ค.69).pdf" (ref 11305951) is now linked next to the notice (ref 11265312).
  - The card text now follows the agenda:
    - a complaint asking for a check of a community welfare fund in Surin (the fund is not named; no finding);
    - a proposal from the Senators Meet the People project for pay for probation volunteers, assigned by the committee.
  - The card is no longer "upcoming". The live media (232 PRE video) is kept.

## How the edits are made

Same engine as items 148, 190, 203 and 231. Surgical, JSON-level edits:
- index.html: SUBS and SHARE_V.
- sub-police.html and sub-justice.html: DATA, TL, EZ.cal, SHARE_V and UPDATED.
- sub-police.json and sub-justice.json.
- i18n-en.json: 116 missing keys only. That includes English for the new police 23 and justice 29 texts and for the older police 22 and justice 28 cards, which had none.
- Share pages and cards for police 23 and justice 29, and a new QR for police 23. The justice 29 QR is unchanged because the link is the same.

audio/ is untouched. The script is idempotent and uses no git and no network. **The home cards for law sub police and law sub justice need the usual run_bundle home-card sync.**

## Tests

Run on a fresh copy of hub main 3693704b:
- Two runs; the second is a no-op.
- hub_snap_sync: after the sync (2 cards updated), --check PASS.
- data_match PASS (209 pages / 0 differences).
- footer_only_check PASS (256 pages).
- seo --check PASS.
- timeline_check PASS.
- Phone English mode (iPhone 13): sub-police 0 missing, sub-justice 0 missing, and /law/2569/ index 0. sub-law.html shows 46 missing, which is pre-existing on live and not touched by this item.
- Legal check on the English: STOP 0, WARN 0.
- Legal check on the new Thai text and the s/ pages: STOP 0, WARN 1. The warning is a false positive: "อาสาสมัครบังคับคดี" (enforcement volunteers) is a volunteer role, not a court case.
- Playwright render:
  - sub-police shows "นัดประชุมครั้งถัดไป · ครั้งที่ 23/2569 · เวลา 10.00 น." with the agenda headline.
  - sub-justice shows 29/2569 on 1 Dec as held, with the new headline.

STATUS: READY
