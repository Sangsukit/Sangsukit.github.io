# Bundle item 323_social_transport_1208

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (8 Dec 2569, its item 323) · **Order:** after 317 (live, bundle 74). Independent of other queued items (touches only Social and Transport 2569 pages).

## What it does
- **Social, children/youth/ethnic groups subcommittee 26 (Tue 24 Nov 2569):** easy-read summary from the Senate press summary (ref 11337779): the meeting heard information from EEF (กสศ.) and OBEC (สพฐ.) on low births, poor and out-of-school children, and small schools. Agency representatives are not named.
- **Social, children subcommittee 27, NEW DATE Tue 22 Dec 2569, 09.00, room 405 floor 4:** upcoming card from the change-of-date letter ว1243 (ref 11338250), moved from Tue 15 Dec 13.30 with the same agenda. The earlier notice is not published, so the card lists only "the same agenda as in the earlier notice". Its calendar file is added.
- **Social main meetings 35, 36, 37:** minutes links added (refs 11337852, 11337850, 11337849).
- **Transport, Isan public transit subcommittee 6, Mon 14 Dec 2569, 14.00, room 203 floor 2:** upcoming card from notice ว1098 (ref 11337885): bus business models, costs and income; a private operator (not named) and the BMA Traffic and Transportation Department give information; report outline.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- social/2569/index.html + meetings.json: rows 35, 36, 37 (minutes); SUBS children list gains 26 summary and 27 card
- social/2569/sub-children.html + sub-children.json: rows 26 and 27; timeline; EZ calendar; SHARE_V; UPDATED 2026-12-08
- transport/2569/index.html: SUBS isantransit list gains meeting 6
- transport/2569/sub-isantransit.html + sub-isantransit.json: row 6; timeline; EZ calendar; SHARE_V; UPDATED 2026-12-08
- 8 files: share pages + cards for children 26, 27 and isantransit 6; cal-sub/children/27.ics, cal-sub/isantransit/6.ics
- i18n-en.json: 12 Social and 6 Transport English lines added (add-only)

## Tests
- hubtest at origin/main 5c810b0b: applied (17 files), then applied again (changed 0 files); self-checks OK, page json equals DATA, every other meeting, the timeline and the calendars equal live.
- Thai and English views of both subcommittee pages, the reading views of children 26 / 27 and Isan 6, and both committee home pages render with no page errors; English mode shows no untranslated Thai (only the language switch label, by design).
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: b88e83d3c51ca9c7c164579a46ffa320

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-12-08 12:10 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 323, 8 Dec 2569)
- Sources, all Rpublic 1 on the Senate lists of 8 Dec ~12:00 UTC: Social children sub 26 press summary (ref 11337779), children sub 27
  change-of-date letter ว1243 (ref 11338250), main 35/36/37 minutes (refs 11337852, 11337850, 11337849); Transport Isan transit sub 6
  notice ว1098 (ref 11337885). cl.92 / cl.104 respected: the 26 summary only says what information the meeting heard (from EEF and OBEC,
  both public bodies); nothing is presented as a decision or a finding of the subcommittee. Cards 27 and 6 give the agenda only.
- Card 27 says only that the date and time moved and the agenda is unchanged; no reason is given because the letter gives none, and the
  earlier notice is not public, so no agenda items are invented. Room 405 comes from the Senate's own agenda page.
- No person is named (signers, agency representatives, members); the private bus company invited to Isan 6 is not named; the BMA
  Traffic and Transportation Department (a public body) is. Presiding chair left blank, as no document states it.
- Tone: neutral and humble; English headlines are 60 characters or fewer.

STATUS: READY
