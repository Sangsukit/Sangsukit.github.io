# Bundle item 282_sdg32_cancelled

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (6 Dec 2569) · **Order:** the Foreign video thread's item 299 (takes the SDG 32 PRE video off: m/sdg-32.html, s/v-sdg-32-pre.html) works before or after this one. Ship with item 296 if possible.

## What it does
- **Foreign Affairs SDG subcommittee 32 (Wed 9 Dec 2569) is cancelled.** The Senate list of 6 Dec marks it MCancel 1 ("งดการประชุม"); documents ว1092 (ref 11284502) and 32.69.pdf, Rpublic 1. The card becomes the standard cancelled card (งดประชุม) with the Senate's documents; its timeline entry and calendar links go; the old share page s/sdg-32.html and its card are removed (a full build makes no share page for a cancelled meeting). Video fields are left to item 299.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- foreign/2569/sub-sdg.html + sub-sdg.json: row 32 cancelled (live media kept for item 299), TL, calendar (32 out), SHARE_V 32 out, UPDATED 2026-12-06
- foreign/2569/index.html: SUBS sdg row 32, UPDATED
- removed: foreign/2569/s/sdg-32.html, foreign/2569/img/s/sdg-32-0dfc4136.jpg

## Tests
- hubtest at origin/main 3693704b: applied after 272 and 296, then again (changed 0 files), self-checks OK; json row 32 shows cancelled; English mode shows no untranslated Thai; no page errors.
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: 9f3053654af85bdd02049fcf61d51756

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-12-06 20:27 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 282, 6 Dec 2569)
- Source: Senate list of 6 Dec ~11:57 UTC marks Foreign Affairs SDG subcommittee 32 (Wed 9 Dec 2569) MCancel 1 ("งดการประชุม");
  documents ว1092 (ref 11284502) and 32.69.pdf, Rpublic 1. The card shows only the standard cancelled label and the documents;
  no reason is given or guessed; no person named. cl.92 / cl.104 respected.

STATUS: READY
