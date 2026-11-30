# Bundle item 255_andamanport7_notice

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (18:47 Bangkok check, 30 Nov 2569) · **Order:** item 256 (Transport video thread: PRE video) runs after this one.

## What it does
- **Transport Andaman port subcommittee 7 (Thu 3 Dec 2569, 09.30, CA 427 floor 4):** notice ว1076 (ref 11284271, Rpublic 1) linked. Card with the agenda: facts on policies, plans and legal limits on using marine and coastal conservation areas, and environmental safeguards, for developing an Andaman deep-sea port into a Smart Port with sustainable transport links. ONEP, the Department of National Parks, Wildlife and Plant Conservation and the Department of Marine and Coastal Resources invited.
- **Meeting 6 (26 Nov)** moves from upcoming to past (same text), as a full build shows it.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- transport/2569/sub-andamanport.html + sub-andamanport.json: rows 6 and 7, TL, EZ calendar (6 out, 7 in), SHARE_V, UPDATED 2026-11-30
- transport/2569/index.html: SUBS andamanport rows 6 and 7, UPDATED
- new or replaced: s/andamanport-6.html, s/andamanport-7.html, img/s/andamanport-6-d990f8c1.jpg, img/s/andamanport-7-1a7fce2a.jpg, cal-sub/andamanport/7.ics
- transport/2569/i18n-en.json: 6 English lines added (add-only)

## Tests
- hubtest at origin/main 2764509f: items 251, 255, 257 applied in order twice (second run changed 0 files), self-checks OK, page json equals DATA, every other meeting equals live.
- Thai and English reading views of meeting 7 render with no page errors; English mode shows no untranslated Thai on 6 and 7.
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: 63e61501bfd6b969124283c065b88b7c

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-11-30 12:09 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 255, 30 Nov 2569)
- Source: notice ว1076 dated 27 Nov 2569 (ref 11284271, Rpublic 1); agenda written as agenda, never as decisions. cl.92 / cl.104 respected.
- Names: only government agencies invited (ONEP, Department of National Parks, Wildlife and Plant Conservation, Department of Marine and
  Coastal Resources), as the notice names them; no signer, no representatives' names. Presiding chair left blank (notice does not say).
- Tone: neutral; conservation and environmental safeguards described exactly as the agenda topic, with no view on the port project.
- Also: Andaman port 6 (26 Nov) moves from upcoming to past (same text; calendar link out), as a full build shows it.

STATUS: READY
