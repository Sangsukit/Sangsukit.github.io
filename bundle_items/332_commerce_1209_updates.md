# Item 332: Commerce updates of 9 Dec 2569 (main 37 and industry 21 notices, past industry notice links)

Requested by the routine thread at 05:58 UTC on 9 Dec. Built in thread "Site: Add Commerce and Industry committee".

Run: `HUB=<staging copy> bash 332_commerce_1209_updates.sh`. It is self-contained: the payload, apply.py and meeting_pages.py are embedded and md5-checked. It is idempotent, and it uses no git and no network.

## What it does
**Main 37 (Tue 15 Dec 2569, 08.30, CA 427, floor 4): new card**
- Source: notice ref 11348666 (ว1102, Rpublic 1).
- Agenda 3.1: progress of the subcommittees and working groups.
- Agenda 3.2: changes to positions in the committee. This is written as the notice states it, with no names.
- Also adds the share card s/37.html and cal/37.ics.
- Adds 1 key to the hub i18n-en.json for the home upcoming card (add-only).

**Industry subcommittee 21 (Thu 17 Dec 2569, 10.00): new card**
- Source: notice ref 11348487 (ว1100, Rpublic 1).
- The card says it is an online meeting (Zoom) under the cabinet's energy-saving measures, the same wording as industry 18 and the Commerce PRE video.
- It does not show the room the notice names first, and it does not mention the overseas situation the notice cites.
- Agenda: progress of the study report.
- Also adds the share card and cal-sub/industry/21.ics.

**Industry 15, 16, 19 and 20: notice links**
- The links are refs 11348567, 11088950, 11216653 and 11275035. All are Rpublic 1, and the Senate listed them on 9 Dec.
- Time and room now come from the notices:
  - 15 and 16: 09.00, CA 334.
  - 19 and 20: 13.00, online (Zoom).
- 19 and 20 get agenda text in the same style as 18.
- 15 and 16 keep the plain card. The notice for 15 names an invited private company, so no agenda text is written for it.
- 20 is no longer marked "upcoming".
- Share cards for 15, 16, 19 and 20 are refreshed.

**Other files**
- Commerce i18n-en.json: 12 keys added (add-only). Then meeting_pages.py runs.

## Legal and reputational check: PASS
- The text follows the official notices only.
- No person is named except in the existing chair lines.
- No private company is named.
- The agenda item on positions is stated neutrally.

## Tests (on origin/main 55426f75)
- Two runs: both printed "332_commerce_1209_updates OK". The second run changed nothing.
- data_match: PASS (209 pages, 0 differences).
- English check: no missing keys beyond the existing page-title lines.
- 390 px phone render showed no JS errors on:
  - main #read-37, m/37 and s/37
  - industry #read-21 and #read-20, and m/industry-15
  - the home page

## md5
- 332_commerce_1209_updates.sh: c19a50ebc0b3e747751ff08c85b9b326

STATUS: READY 9 Dec 2569 (routine content, no design change)
