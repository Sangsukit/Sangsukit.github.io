# 278_mil_dec9_cards

STATUS: READY

Thread: "Site: Build Military committee archive". Asked by the 3x-daily routine (2 and 6 Dec 2569), number 278. URGENT: both meetings are Wed 9 Dec; live by about 23:00 UTC 8 Dec.

## What it does

Military 2569, data only, no design change. Surgical on live `military/2569/`. Both notices Rpublic=1.

| Meeting | Date | Notice | Change |
|---|---|---|---|
| Cyber subcommittee 27 | Wed 9 Dec 2569, 13.30, room 405 floor 4 | ว1101, ref 11305239 | New upcoming card (agenda only). |
| Military-affairs subcommittee 34 | Wed 9 Dec 2569, 13.00, CA 326 floor 3 | ref 11316009 | New upcoming card (agenda only). |

Files: `sub-cyber.*`, `sub-military.*` (meeting added, SHARE_V/QR, EZ.cal, TL, UPDATED); `index.html` (SUBS cyber + military, UPDATED); `i18n-en.json` (16 lines, add only); new share pages, cards, QR and ics; `meeting_pages.py` refresh (also turns m/33, m/military-33, m/holistic-23/24 from "upcoming" to "held, summary pending" because their dates have passed).

Self-contained; needs `$HUB`; no git or network. PRE videos 279 (cyber 27) and 287a (sub-military 34) run after this item.

## Content and legal

Overview level only. The 12 invited armed-forces units are summarised by type. No private names, contact details, staff or signatory. `legal_check.py` Thai and English: STOP 0, WARN 0.

## Tests

On origin/main 711b641d: run 1 changed 6 data files + new pages; run 2 changed 0 (diff md5 identical). `data_match` PASS (209 pages). iPhone 13 TH + EN: cyber #read-27, sub-military #read-34, m/military-34; notice links show; no JS errors.
