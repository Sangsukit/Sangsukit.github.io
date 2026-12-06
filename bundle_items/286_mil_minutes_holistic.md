# 286_mil_minutes_holistic (Military 2569; covers routine items 286 + 306)

Self-contained bundle item from "Site: Build Military committee archive", 6 Dec 2569. Data-only, no design change.

What it changes (all Senate documents Rpublic=1):
- Holistic subcommittee 21 (18 Nov), 22 (25 Nov), 23 (2 Dec), 24 (3 Dec): easy-read summaries from the Senate press summaries
  refs 11317080, 11317109, 11317667, 11318309. นายธณัชญ์พงศ์ วงศ์มุลาลี presided at all four. Cards move from "upcoming" to held.
  The PRE videos already on these cards are kept.
- Holistic 24 notice: Senate replaced ref 11274512 (404) with 11315567. Link swapped, not added.
- Main committee minutes swapped: 24 11010914 -> 11295376, 26 11031725 -> 11294897, 27 11108505 -> 11294933.
  Main 28 (29 Oct) minutes 11315560 added. Presiding person in all four minutes: นายสมบูรณ์ หนูนวล (matches the site).
  The main easy-read texts came from the press summaries, not the minutes, so no text change was needed.
- English: 22 add-only lines (Gregorian years).

Files: military/2569 sub-holistic.html/.json, index.html + meetings.json (docs of main 24/26/27/28 and SUBS holistic only),
i18n-en.json (add-only), s/holistic-21..24.html + share cards/QR, then meeting_pages.py (m/ pages; past cards such as main 33
and sub-military 33 move to "waiting for the official summary" by date, as usual).

Checks: legal_check STOP 0 WARN 0 (Thai and English). Security topics at overview level; no contact details, staff or private
names; no "สอบสวน". Ran twice on origin/main 711b641d with identical diff; data_match PASS (209 pages); iPhone 13 check th/en OK,
no page errors. Independent of 270 and 278 (touches other meetings), so it can run in any order with them.
Run: HUB=<hub checkout> bash 286_mil_minutes_holistic.sh
