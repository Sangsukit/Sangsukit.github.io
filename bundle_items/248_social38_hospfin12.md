# Bundle item 248_social38_hospfin12

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (12:47 Bangkok check, 30 Nov 2569) · **Order:** item 249 (Health video thread: hospfin 12 PRE video) may follow later.

## What it does
- **Social Development main 38 (Thu 3 Dec 2569):** date card. The Senate list has no meeting notice yet; date, time 09.00 and room CA 330 come from Parliament's official meeting agenda page (the list's own agenda link, shown on the card), which lists no matters yet. The card says the agenda details follow with the notice and the summary after the Senate publishes it. Calendar links move from 37 (now past) to 38.
- **Public Health hospital-finance subcommittee 12 (Tue 8 Dec 2569, 13.00, room 202 floor 2 and Zoom):** notice ว1216 (ref 11283810, Rpublic 1) linked. Card with the agenda: considering the subcommittee's draft study report on the efficiency and financial sustainability of public hospitals. Shown as agenda, not as decisions. No one is named.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- social/2569/index.html + meetings.json: new DATA row 38, EZ calendar (37 out, 38 in), SHARE_V, UPDATED 2026-11-30
- health/2569/sub-hospfin.html + sub-hospfin.json: new row 12, TL, EZ calendar, SHARE_V, UPDATED
- health/2569/index.html: SUBS hospfin row 12, UPDATED
- new: social/2569/s/38.html + img/s/38-4b4711c1.jpg + cal/38.ics; health/2569/s/hospfin-12.html + img/s/hospfin-12-4841e2cb.jpg + cal-sub/hospfin/12.ics
- i18n add-only: health/2569/i18n-en.json 7 lines (incl. the first "Dec" date and the room-202-and-online venue lines), social/2569/i18n-en.json 4 lines

## Tests
- hubtest at origin/main ec757c31: applied twice (second run changed 0 files), self-check OK, page json equals DATA, every other meeting equals live.
- Thai and English reading views of Social 38 and hospfin 12 render with no page errors; English mode shows no untranslated Thai on the two cards, the hospfin page or the Health home (only the shared prep-box news search label, as on other pages).
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: e503cd53526f357929211868bd8ffc5f

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-11-30 06:17 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (30 Nov 2569)
- Sources: Social 38 has no meeting notice yet; date, 09.00 and room CA 330 come from Parliament's official meeting agenda page
  (the list's own agenda link), which lists no matters yet (items 2 and 3 "ไม่มี"). The card says only that, and that details follow
  with the notice. Floor 3 for CA 330 is taken from the Social notices for meetings 36 and 37 (both Rpublic 1).
  Hospfin 12: notice ว1216 (ref 11283810, Rpublic 1), agenda copied faithfully; the agenda is shown as agenda, never as a decision.
- cl.92 / cl.104: notices and agenda pages are public listings; nothing from closed sessions; no attendance or debate described.
- Names: only the Social committee chair as listed in the Senate directory (template). No signer of the notice, no officials,
  no agencies' representatives, no private parties. Hospfin card names no one.
- Tone: neutral, humble; no judgement of any person or body; "draft study report" kept as the notice words it.
- Reputational risk: low. Dates and weekdays checked (3 Dec 2569 = Thursday, 8 Dec 2569 = Tuesday).

STATUS: READY
