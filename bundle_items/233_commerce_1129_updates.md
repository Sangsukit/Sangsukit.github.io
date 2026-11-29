# Bundle item 233 commerce_1129_updates

STATUS: READY (29 Nov 2569 ~20:30 UTC). Thread "Site: Add Commerce and Industry committee"; requested by the routine catch-up check of 29 Nov.

Run: `HUB=<staging copy> bash 233_commerce_1129_updates.sh`. It is self-contained (payload, apply.py and meeting_pages.py are embedded and md5-checked) and idempotent, with no git and no network. Run it before item 234 (the main 35 POST video).

**Main 35 (Wed 25 Nov 2569)**
- Adds an easy-read summary written from the Senate summary ref 11265213 (ฉบับที่ 35/2569, Rpublic 1) and links that file. The card is no longer "upcoming".
- The summary covers four reports:
  - Industry subcommittee: chip-assembly study visit, the skills gap, and the 27 Nov forum.
  - Urgent-SME subcommittee: tax measures for small businesses and the “พี่ช่วยน้อง” project.
  - SME promotion subcommittee: EEC transport, procurement safeguards, 2 study reports, and SME Connect 2027 moved to 21 Dec.
  - Industrial-waste working group: follow-up of doubts about a factory in Samut Sakhon.
- Legal and reputation choices:
  - No private company is named.
  - The capital and sales figures for the case still being checked are left out.
  - That case is written as unconfirmed doubts.
  - The separate Prachin Buri case is not mentioned.
  - Only the committee chair is named.
- The Senate summary does not mention agenda item 3.2 (the halal complaint), so the page does not either.
- The pre video 35p is kept. The share card s/35.html is refreshed.

**Main 34 (18 Nov)**
- Adds the minutes link, ref 11260375 (บันทึกการประชุม, Rpublic 1; the file is scanned pages, so it is a link only).

**Industry sub 20 (Mon 30 Nov)**
- New date-only card. The Senate lists the meeting with no documents yet, so there is no time or room.
- Includes the share card, cal-sub/industry/20.ics and m/industry-20.html.
- Industry 19 is no longer flagged "upcoming".

**Other files**
- i18n-en.json: 8 missing keys are added; nothing else changes.

**Tests** (origin/main 8a5ec1b9)
- Ran twice, and once without $BUILD; all three gave an identical diff (10 files, +105 -61, plus 6 new files).
- data_match: PASS (209 pages, 0 differences).
- English check: no missing keys beyond the existing page-title line.
- 390 px phone render: main 35, main 34, industry 20, m/35 and s/35 all fine, with no JS errors.

**For the routine thread**
- The release ends with "นัดประชุมครั้งต่อไป วันพุธที่ 8 ธันวาคม 2569 10.00 CA 330", but 8 Dec 2569 is a Tuesday. No main 36 card has been made; wait for the Senate notice.
