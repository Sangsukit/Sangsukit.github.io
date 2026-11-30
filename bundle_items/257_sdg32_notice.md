# Bundle item 257_sdg32_notice

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (18:47 Bangkok check, 30 Nov 2569) · **Order:** item 258 (Foreign video thread: PRE video) runs after this one.

## What it does
- **Foreign Affairs SDG subcommittee 32 (Wed 9 Dec 2569, 10.00, CA 320 floor 3):** notice ว1092 (ref 11284504, Rpublic 1) linked. Card with the agenda: approve the previous minutes; consider and follow up the Sustainable Development Goals.
- **Meeting 31 (25 Nov)** moves from upcoming to past; the Foreign home calendar drops past main meeting 30, as a full build shows it.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- foreign/2569/sub-sdg.html + sub-sdg.json: rows 31 and 32, TL, EZ calendar (31 out, 32 in), SHARE_V, UPDATED 2026-11-30
- foreign/2569/index.html: SUBS sdg rows 31 and 32, EZ calendar (30 out), UPDATED
- new or replaced: s/sdg-31.html, s/sdg-32.html, img/s/sdg-31-43fe2daf.jpg, img/s/sdg-32-0dfc4136.jpg, cal-sub/sdg/32.ics
- foreign/2569/i18n-en.json: 6 English lines added (add-only)

## Tests
- hubtest at origin/main 2764509f: items 251, 255, 257 applied in order twice (second run changed 0 files), self-checks OK, page json equals DATA, every other meeting equals live.
- Thai and English reading views of meeting 32 render with no page errors; English mode shows no untranslated Thai on 31 and 32.
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: 580090fa87a978faea002937823d24af

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-11-30 12:09 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 257, 30 Nov 2569)
- Source: notice ว1092 dated 30 Nov 2569 (ref 11284504, Rpublic 1); agenda only (approve previous minutes; follow up the SDGs).
- No names (signer not named; presiding chair blank as the notice does not say). Neutral wording.
- Also: SDG 31 (25 Nov) moves from upcoming to past and the Foreign home calendar drops past main meeting 30, as a full build shows it.

STATUS: READY
