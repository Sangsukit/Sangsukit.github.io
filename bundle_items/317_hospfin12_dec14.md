# Bundle item 317_hospfin12_dec14

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (8 Dec 2569, its item 317) · **Order:** after 251 / 281 (both live). The Health video thread's item 318 (PRE hospital-finance 12) runs after this one.

## What it does
- **Health hospital-finance subcommittee meeting 12, NEW DATE Mon 14 Dec 2569, 13.00, room 202 floor 2 + online (Zoom):** upcoming card from notice ว1238 of 8 Dec (ref 11337151, Rpublic 1). Agenda: the subcommittee's draft study report. Headline: "… (นัดใหม่แทนวันที่ 8 ธันวาคม)"; the text says the 8 Dec meeting was not held.
- **The 8 Dec meeting stays visible as a cancelled card** (Senate list keeps it with MCancel 1 and the cancellation letter ref 11284701). Both cards carry number 12/2569 with their own dates; the 14 Dec card is listed first (newest first) and is the "next meeting" box.
- The live calendar file cal-sub/hospfin/12.ics still held 8 Dec; this item replaces it with 14 Dec.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- health/2569/sub-hospfin.html + sub-hospfin.json: rows 12|2026-12-08 (cancelled, unchanged text) and 12|2026-12-14 (new); timeline; EZ calendar; SHARE_V; UPDATED 2026-12-08
- health/2569/index.html: SUBS hospfin list gains the 14 Dec meeting next to the cancelled 8 Dec one
- 3 files: s/hospfin-12.html, img/s/hospfin-12-1d6ee194.jpg (share page and card for 14 Dec), cal-sub/hospfin/12.ics (replaced)
- health/2569/i18n-en.json: 3 English lines added (add-only)

## Tests
- hubtest at origin/main 28127f9b: applied, then applied again (changed 0 files); self-checks OK, page json equals DATA, every other meeting, the timeline and the calendar equal live.
- Thai and English views of the subcommittee page, the meeting 12 reading view and the Health home render with no page errors; English mode shows no untranslated Thai (only the language switch labels, by design). The "next meeting" box shows Mon 14 Dec 13.00.
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: 6739b4162184fe671053e122100a1790

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-12-08 06:20 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 317, 8 Dec 2569)
- Source: notice ว1238 dated 8 Dec 2569 (ref 11337151), Rpublic 1 on the Senate list of 8 Dec ~06:15 UTC; the 8 Dec cancellation
  letter (ref 11284701, Rpublic 1) stays linked on the cancelled card. cl.92 / cl.104 respected: agenda only, nothing presented as a decision.
- Wording follows the notice: Monday 14 Dec 2569, 13.00, room 202 floor 2 and online (Zoom); agenda is the subcommittee's draft study
  report. The headline only says it is a new date in place of 8 Dec; no reason is given, because the letters give none.
- No person is named (signer, chair, members); presiding chair left blank as on every hospital-finance notice card.
- Tone: neutral and humble.

STATUS: READY
