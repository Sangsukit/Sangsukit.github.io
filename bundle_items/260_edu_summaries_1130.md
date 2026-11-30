# 260_edu_summaries_1130: Education summaries (main 47, higher 41, vocational 35) and main 46 minutes

Thread "Site: Add more committees and subcommittees", 30 Nov 2569. Asked by "Site: Update automatically three times a day"
(18:47 Bangkok check, 30 Nov, 11:55 UTC). Routine content (AUTO UPDATES rule). **One self-contained file**:
`260_edu_summaries_1130.sh` (payload embedded, sha256-checked). Made on top of live main 2764509f (after bundle 65). Run with
`HUB=<hub clone> bash 260_edu_summaries_1130.sh`. Media and audio of every card kept as live (POST videos = item 261).

## What changes (Senate list fetched 30 Nov ~11:56 UTC)
| Page | Meeting | Change | Source |
|---|---|---|---|
| education main | 47 (Wed 25 Nov 2569) | held/agenda card -> past summary (OECD readiness: NESDC + King Prajadhipok's Institute) | summary 11286704 (Rpublic = 1) |
| education main | 46 (Wed 18 Nov 2569) | minutes link added (docs only; every other field kept as live) | minutes 11285982 (Rpublic = 1) |
| education sub-higher | 41 (Mon 23 Nov 2569) | pending card -> past summary (impact of AI on higher education) | summary 11286920 (Rpublic = 1) |
| education sub-vocational | 35 (Wed 25 Nov 2569) | pending card -> past summary (dual vocational draft report, to be revised) | summary 11287095 (Rpublic = 1) |

Also: share pages + picture cards for 47, higher-41, vocational-35; 12 English lines; the main page SUBS tab line.
Left out: higher 40 minutes (ref 11286950, Rpublic 2, file name points to meeting 41); agendas, sign-in sheets, letters (Rpublic 2).

## Content rules applied
- Chairs: main 47 นายกมล รอดคล้าย (document says he presided); higher 41 นายอมรศักดิ์ กิจธนานันท์ and vocational 35
  นายสุทิน แก้วพนา (each document says "เป็นประธานในที่ประชุม").
- Government agencies named as in the documents (NESDC, King Prajadhipok's Institute, OPS-MHESI, NSTDA). The university that
  presented at higher 41 and the pilot university mentioned in the document are NOT named ("มหาวิทยาลัยแห่งหนึ่ง"); the
  self-check refuses CMKL / Carnegie / พะเยา in the cards. No person other than the chairs is named. No praise or criticism.

## Checks (sandbox = live main 2764509f + this item; applied twice: same tree 0134dbde)
- site_check (main, sub-higher, sub-vocational; phone + PC): PASS · ux_guard: PASS · symbol_check: PASS
- data_match: PASS (223 pages, 0 differences) · read_check: only 23 "file missing: /video-N/..." (expected) · timeline: PASS
- the self-check refuses the Education list's 1,472 non-public refs
- legal_check (all new Thai + English text): STOP 0 · WARN 0

STATUS: READY

Generator: gen_260.py (from gen_250; REF=live66 = origin/main 2764509f).
