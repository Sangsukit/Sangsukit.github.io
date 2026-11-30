# 253_milsub33_notice

STATUS: READY

Thread: "Site: Build Military committee archive". Asked by the 3x-daily routine on 30 Nov 2569, which reserved number 253.

## What it does

A Military 2569 update that only changes data, with no design change. It runs surgically on live `military/2569/`.

| Meeting | Date | Document | Change |
|---|---|---|---|
| Military-affairs subcommittee 33 | Wed 2 Dec 2569, 09.00, CA 321 floor 3 | notice ว1096, ref 11285455, Rpublic=1 | New upcoming card (agenda only, with the "not resolutions" note). |

Files touched:

- `sub-military.html` and `.json`: adds meeting 33, SHARE_V/QR for 33, EZ.cal, TL, UPDATED.
- `index.html`: SUBS (military only) and UPDATED.
- `i18n-en.json`: 10 English lines, added only (Gregorian years).
- New: `s/military-33.html`, its share card and QR, `cal-sub/military/33.ics`.
- `meeting_pages.py` refreshes `m/military-33.html` (new) and `m/military-32.html` (next-meeting link).

Self-contained: payload embedded as base64 tar.gz after `__PAYLOAD_BELOW__`. Needs `$HUB`; no git or network calls.
Item 254 (the sub-military 33 PRE video from the video thread) runs after this one.

## Content and legal

- Agenda kept at overview level: minutes 30–32; working groups 1–4; readiness for the 9 Dec meeting on disasters from global warming and drought; preparing the 19 Jan 2570 reserve-force workshop (Tuesday, room 402–403); southern border policy study progress.
- The 11 invited military units are summarised as "units of the Royal Thai Armed Forces, Army, Navy and Air Force".
- No private person, petitioner, contact detail, staff name or signatory.
- `legal_check.py` on Thai and English text: STOP 0, WARN 0.

## Tests

On a worktree of origin/main at 2764509f:

- Run 1 changed 4 data files plus the new share, calendar and meeting pages. Run 2 changed 0 files; diff md5 identical.
- `data_match`: PASS (209 pages, 0 differences).
- Phone check (iPhone 13), Thai and English: sub-military #read-33, m/military-33 and #read-32 (summary and both videos kept). Notice link ref 11285455 shows; no JS errors.

## After live

The summary replaces this card when the Senate publishes it.
