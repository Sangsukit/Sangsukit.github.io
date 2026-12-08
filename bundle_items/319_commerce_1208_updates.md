# Item 319: Commerce updates of 8 Dec 2569 (URGENT: smegov 20 cancelled)

From thread "Site: Add Commerce and Industry committee", requested by the routine thread (8 Dec 11:56 UTC). Please publish before Wed 9 Dec 2569 06:30 UTC (13.30 Bangkok, the time the cancelled meeting was set for).

Run: `HUB=<staging copy> bash 319_commerce_1208_updates.sh`. Self-contained (payload, apply.py and meeting_pages.py embedded and md5-checked), idempotent, no git, no network.

## What it does
**smegov subcommittee 20 (Wed 9 Dec 2569), cancelled**
- The Senate list now marks this meeting งดการประชุม (MCancel=1, no document). The date card from item 315 becomes the standard cancelled card ("นัดประชุมวันที่ 9 ธ.ค. 2569 ยกเลิก", "ระบบของวุฒิสภาบันทึกว่างดการประชุมตามนัดนี้"). It has no time, room or agenda link, and no reason is given.
- s/smegov-20.html is replaced with a plain page. It says งดการประชุม and sends people to the cancelled card (sub-smegov.html#m-20c). It has no calendar buttons and no meeting-card picture.
- cal-sub/smegov/20.ics is removed. The smegov timeline plan entry and the calendar entry for 20 are dropped.
- m/smegov-20.html says งดการประชุม. Note for the meeting_pages.py owner: for a cancelled meeting with no summary, its fallback text adds "มีเพียงหนังสือนัดประชุม". Here there is no notice at all, so this item gives the entry the plain sentence as its summary.

**Main 36 (Tue 8 Dec 2569), summary**
- Easy-read summary written from the Senate summary ref 11338246 (ฉบับที่ 36/2569, Rpublic 1), and the file is linked. It covers the semiconductor forum of 27 Nov, the Kanchanaburi special economic zone study visit (27–28 Nov), and the "SME Connect 2027" preparations. The card says the next meeting is Tue 15 Dec 2569, 08.30, CA 427. The Senate does not list meeting 37 yet, so there is no card for it.
- The card is no longer "upcoming". s/36.html is refreshed. Pre video 36p is kept.

**Main 35 (Wed 25 Nov 2569)**
- Minutes link added, ref 11337869 (บันทึกการประชุม, Rpublic 1). The file is scanned pages, so it is a link only.

**Other files**
- i18n-en.json: 7 keys added (add-only).

## Legal and reputational check: PASS
- Wording follows the official summary.
- Only the committee chair is named. No private person or company is named.
- The official summary does not mention the halal complaint (agenda item 3.2), so the card does not either.
- No reason is given for the cancellation.

## Tests (on origin/main 5c810b0b, after bundle 74)
- Run twice: "319_commerce_1208_updates OK" both times. The second run changed nothing.
- data_match: PASS (209 pages, 0 differences).
- English check: no missing keys beyond the existing page-title line.
- 390 px phone render, no JS errors:
  - main #read-36 and #read-35 show the new links
  - the cancelled card on sub-smegov
  - m/smegov-20 and m/36
  - s/smegov-20 redirects to the cancelled card

## md5
- 319_commerce_1208_updates.sh: 362ea600883d66c2f49bc57a76766998

STATUS: READY 8 Dec 2569 (URGENT, before 9 Dec 06:30 UTC; routine content, no design change)
