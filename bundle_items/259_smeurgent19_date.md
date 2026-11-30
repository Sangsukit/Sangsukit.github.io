# Bundle item 259 smeurgent19_date

STATUS: READY (30 Nov 2569 ~12:15 UTC). This item is from the thread "Site: Add Commerce and Industry committee" and was requested by the 18:47 Bangkok routine check.

**How to run:** `HUB=<staging copy> bash 259_smeurgent19_date.sh`
- It is self-contained: the payload, apply.py and meeting_pages.py are embedded and md5-checked.
- It is idempotent, and it uses no git and no network.

**What it changes**
- **Commerce smeurgent sub 19 (Tue 1 Dec 2569)** gets a new date-only card. The Senate lists the meeting but has published no documents, so the card has only the Senate agenda-page link, with no time, room or agenda text. There is no PRE video because there is no notice.
- The card comes with a share card (s/smeurgent-19.html), cal-sub/smeurgent/19.ics, a timeline entry and m/smeurgent-19.html. It also adds 1 English key (December wording).
- **smeurgent 18 (24 Nov)** is no longer flagged "upcoming".

**Tests**, on origin/main 2764509f:
- Ran twice, plus once without $BUILD; all three runs gave an identical diff.
- data_match: PASS (209 pages, 0 differences).
- English check: no missing keys beyond the existing page-title line.
- Phone render: fine, with no JS errors.
