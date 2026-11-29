# 231_law_justice29_main31

Owner: thread "Site: Add Law and Justice committee". Asked by the 3x-daily routine on 29 Nov 2569 at 20:16 UTC (catch-up after the 25–29 Nov pause). The routine assigned item number 231. The Law video thread's 232 (the justice 29 PRE video) must run after this item.

**One self-contained file.** The payload is embedded in the .sh as base64 tar.gz, because the shared folder is over its cap.

## Senate list (fetched 29 Nov 2569, 20:18 UTC)

Both documents below are Rpublic=1.

- **Justice sub 29, Tue 1 Dec 2569** (MID 354248)
  - Notice ว1086 (ref 11265312): 14.00, ห้องประชุม 401 ชั้น 4 อาคารรัฐสภา.
  - The card shows the agenda text: minutes of 28/2569, and matters assigned by the committee. It is agenda only, not decisions.
  - Adds an upcoming card, a calendar file, a share page, a card image and a QR.
- **Main 31, Wed 25 Nov 2569** (MID 354091)
  - Notice ว1072 (ref 11236309). It was published only after the meeting. 13.00, room 401.
  - Adds the notice link and the agenda text, agenda only and not decisions. Main topic: rules and practice for verifying the identity of domestic-flight passengers. Invited: the Department of Airports, CAAT and AOT, written as "ท่าอากาศยานไทย (ทอท.)".
  - The card is now a held meeting, no longer "upcoming", with "สรุปผลจะเพิ่มหลังวุฒิสภาเผยแพร่". Its calendar entry is dropped because the date has passed.
- **Law sub 20 (24 Nov) and 21 (26 Nov)**
  - Both are no longer "upcoming", since the dates have passed. Their plan events and calendar entries are dropped.
  - The live pre videos are kept.

## How the edits are made

Surgical, JSON-level edits using the same engine as items 148, 190 and 203:
- index.html: DATA, SUBS, EZ.cal, SHARE_V and UPDATED.
- meetings.json.
- sub-justice.html and sub-law.html: DATA, TL, EZ.cal, SHARE_V and UPDATED.
- sub-*.json.
- i18n-en.json: 14 missing keys only.
- Share pages and cards for the four meetings, plus a new QR for justice 29. The other QRs are unchanged because their links are the same.

audio/ is untouched. The script is idempotent and uses no git and no network.

## Tests

Run on a fresh copy of hub main 8a5ec1b9:
- Two runs; the second is a no-op.
- hub_snap_sync --check PASS.
- data_match PASS (209 pages / 0 differences).
- footer_only_check PASS (254 pages).
- seo --check PASS.
- timeline_check PASS.
- Legal check on the new text and the s/ and m/ pages: STOP 0, WARN 0.
- Playwright render:
  - sub-justice shows "นัดประชุมครั้งถัดไป · อังคาร 1 ธ.ค. · ครั้งที่ 29/2569 · เวลา 14.00 น.".
  - The main page lists 31 under past meetings, "ประชุมแล้ว 25 พ.ย. 13.00 น.", with the agenda text.
  - sub-law no longer shows 20 or 21 as upcoming, and the pre videos are still there.

STATUS: READY
