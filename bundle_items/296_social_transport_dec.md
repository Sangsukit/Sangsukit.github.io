# Bundle item 296_social_transport_dec

**Thread:** Site: Add Transport and Foreign Affairs committees · **Asked by:** Site: Update automatically three times a day (6 Dec 2569; its items 296a + 296b in ONE item) · **Order:** run AFTER item 272 (it is built on top of 272; do not re-run 272 after 296, or Andaman port 7 goes back to "upcoming"). Video items 298 (PRE Andaman port 8) and the Social video thread's PRE elderly 27 run after this one. **Urgent:** live by about 23:00 UTC 8 Dec.

## What it does
- **Social elderly sub 27 (Wed 9 Dec 2569, 10.00, CA 335 floor 3):** notice ว1227 (ref 11315982). Agenda: a senator's motion on reforming the Elderly Fund's management and finances (mover not named), the draft study report, homeless people and beggars (Thai Health Promotion Foundation invited).
- **Transport Andaman port sub 8 (Wed 9 Dec 2569, 09.30, CA 328 floor 3):** notice ว1095 (ref 11328433). Agenda: local economic opportunities and jobs, effects on coastal livelihoods, public and local-business participation. The 4 associations and foundations invited are not named.
- **Social main 39 (Thu 17 Dec 2569, 09.00, CA 330 floor 3 + online):** notice ว1232 (ref 11324841). Agenda: results of the project honouring the Father of the Land (National Day / Fathers' Day 2569); preparing a visit to Chiang Mai, Lampang, Lamphun on 14–16 Jan 2570.
- **Transport main 28 (Tue 15 Dec 2569, 13.00, CA 326 floor 3):** notice ว1093 (ref 11324588). Agenda: ways to promote small airlines to link the air network.
- **Transport Isan transit sub 5 (3 Dec):** easy-read summary (Thai + English) from press summary ref 11324619; private operators not named.
- As a full build shows them: Social elderly 26 and Andaman port 7 move from upcoming to past; new public documents linked on Social main 37 and Isan transit 4.

## Changes (surgical, idempotent, no git, no network; needs $HUB)
- social/2569/index.html + meetings.json: rows 37, 39; SUBS elderly 26, 27; EZ calendar (38 out, 39 in); SHARE_V; UPDATED 2026-12-06
- social/2569/sub-elderly.html + .json: rows 26, 27; TL; calendar; SHARE_V
- transport/2569/index.html + meetings.json: row 28; SUBS andamanport 7, 8 and isantransit 4, 5; calendar (28 in); SHARE_V
- transport/2569/sub-andamanport.html + .json: rows 7, 8; sub-isantransit.html + .json: rows 4, 5
- 18 share pages / cards / .ics files (social s/39, elderly-26, elderly-27; transport s/28, andamanport-7, andamanport-8, isantransit-5)
- social and transport i18n-en.json: 16 + 19 English lines added (add-only)

## Tests
- hubtest at origin/main 3693704b: 272 → 296 → 282 applied, then 296 and 282 again (changed 0 files), self-checks OK, page json equals DATA, every other meeting equals the 272 result.
- Thai and English reading views of elderly 27, Andaman port 8 and 7, Isan transit 5, Social 39, Transport 28 render with no page errors; English mode shows no untranslated Thai on these rows and on both home pages.
- Legal check STOP 0 / WARN 0, plus human read below.

.sh md5: a7731f5b8da42d37d6c2886f4887ebd9

# ผลตรวจกฎหมายอัตโนมัติ: ไฟล์ข้อความ

2026-12-06 20:27 · STOP 0 · WARN 0 · อ้างอิง `legal/กฎหมายการประชุมคณะกรรมาธิการ_Committee-Law-Reference.md`

> เครื่องมือช่วยคัดกรองเท่านั้น ไม่แทนการอ่านของคน และไม่ใช่ความเห็นทางกฎหมาย STOP = ต้องแก้ก่อนเผยแพร่ · WARN = ให้คนอ่านแล้วตัดสิน

ไม่พบประเด็น

## Human read (item 296, 6 Dec 2569)
- Sources, all Rpublic 1 on the Senate lists of 6 Dec ~11:57 UTC: Social elderly 27 notice ว1227 (ref 11315982); Social main 39 notice
  ว1232 (ref 11324841); Transport Andaman port 8 notice ว1095 (ref 11328433); Transport main 28 notice ว1093 (ref 11324588); Isan
  transit 5 press summary (ref 11324619). cl.92 / cl.104 respected.
- Notice cards (elderly 27, Andaman port 8, Social 39, Transport 28) are written as agenda only, never as decisions; presiding chair
  left blank on sub cards; no signer named. Elderly 27: the senator who moved the motion is not named (same as card 26); only the
  Thai Health Promotion Foundation is named as invited. Andaman port 8: the four associations and foundations invited are NOT named
  ("สมาคมและมูลนิธิที่เกี่ยวข้อง"), matching the PRE video. Social 39: royal-related project title copied exactly from the notice,
  in respectful register; the online meeting is explained only as the notice states (energy measures).
- Isan transit 5: presiding chair named only because the summary states it (นางธารนี ปรีดาสันติ์, as in the directory). The three
  private bus operators named in the summary are NOT named ("ผู้แทนภาคเอกชน"); their problems are reported neutrally as their own
  information; observations are labelled as observations, the resolution is "noted" plus a task for the next meeting.
- Tone: neutral and humble; no view on any project, operator or agency.

STATUS: READY
