# 228_mil_cards_1129

STATUS: READY

Thread: "Site: Build Military committee archive". Asked by the 3x-daily routine on 29 Nov 2569, which gave the number 228. Item 227 (three PRE videos from the video thread) is meant to run AFTER this item.

## What it does

This is a Military 2569 update that only changes data, with no design change. It runs surgically on live `military/2569/`.

All notices are Rpublic=1:

| Meeting | When and where | Notice | Change |
|---|---|---|---|
| Main committee 33 | Thu 3 Dec 2569, 09.30, CA 327 floor 3 | ว1082, ref 11274113 | new upcoming card |
| Holistic subcommittee 23 | Wed 2 Dec, 09.00, CA 327 floor 3 | ว1087, ref 11274507 | new upcoming card |
| Holistic subcommittee 24 | Thu 3 Dec, 13.30, CB 411 floor 4 | same letter ว1087; the Senate attached its scan copy ref 11274512 | new upcoming card |

The Senate list calls holistic 24 "24/2567". That is a typo for 2569: the year field and the date are 2569.

Files touched:

- `index.html` and `meetings.json`: add 33, SHARE_V/QR, EZ.cal, TL, UPDATED, and SUBS (holistic).
- `sub-holistic.html` and `.json`: add 23 and 24, with the same fields.
- `i18n-en.json`: 13 English lines, added only (Gregorian years).
- New files: `cal/33.ics`, `cal-sub/holistic/23.ics`, `cal-sub/holistic/24.ics`, `s/33.html`, `s/holistic-23.html`, `s/holistic-24.html`, plus their share cards and QR codes.
- Meeting pages: `meeting_pages.py` adds `m/33.html` and `m/holistic-23.html`/`m/holistic-24.html`. It also changes the next-meeting link on `m/32.html` and `m/holistic-22.html`.

The item is self-contained: the payload is embedded after `__PAYLOAD_BELOW__`. It needs `$HUB` and makes no git or network calls.

## Content and legal

- Cards show the agenda only and say that the Senate has not yet published a summary.
- No contact details, signatory or staff names appear.
- The holistic agenda is written at overview level ("ภาวะสงครามขนาดใหญ่หรือวิกฤตการณ์ระดับโลก"), not the alarming phrase used in the letter.
- `legal_check.py` on the Thai text and on the English text: STOP 0, WARN 0.

## Tests

The tests ran on a worktree of origin/main at 8a5ec1b9:

- Run 1 changed 5 data files plus the new files.
- Run 2 changed 0 files, and the diff md5 was identical.
- `data_match`: PASS (209 pages).
- Phone check (iPhone 13) in Thai and English: #read-33, holistic #read-23 and #read-24, m/33 and home. Dates, times, rooms and notice links are correct, with no JS errors.
