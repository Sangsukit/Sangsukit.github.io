# 300_edu_cards_1209: Education main 49 online card (Wed 9 Dec, URGENT), main 48 held, higher sub 42 summary, vocational sub 36 card

Thread "Site: Add more committees and subcommittees", 6 Dec 2569. Asked by "Site: Update automatically three times a day"
(6 Dec 11:56 UTC). Routine content (AUTO UPDATES rule). **One self-contained file**: `300_edu_cards_1209.sh` (payload embedded,
sha256-checked). Made on top of live main 823fb68c (it touches Education pages only; item 275 is Energy only). Run with
`HUB=<hub clone> bash 300_edu_cards_1209.sh`. Media and audio kept as live (the main 49 PRE video comes from "Videos: Education
committee meetings" as item 303, on top of this item).

**URGENT:** main 49 is on Wed 9 Dec 2569 10.30; please publish by about 23:00 UTC on 8 Dec.

## What changes (Senate list fetched 6 Dec ~20:05 UTC)
| Page | Meeting | Change | Source |
|---|---|---|---|
| education main | 49 (Wed 9 Dec 2569, 10.30, online only via Zoom, no room) | new upcoming card; agenda: work of the subcommittees; cal/49.ics added | notice 11315807 (ว1226, Rpublic = 1) |
| education main | 48 (Wed 2 Dec 2569, 10.30, CA 426 + online) | upcoming card -> held card, summary pending (agenda from the notice); cal/48.ics removed | notice 11324894 / 11254742 (Rpublic = 1) |
| higher education sub | 42 (Mon 30 Nov 2569, 09.30, room 301 + online) | date card -> easy-read summary (impact of AI on higher education; university governance matter) | summary 11324957 + notice 11324943 (Rpublic = 1) |
| vocational sub | 36 (Tue 15 Dec 2569, 13.30, room 203) | new upcoming card with the agenda (PISA competitiveness suggestions); no 9 Dec card | notice 11324845 / 11314989 (Rpublic = 1) |

NOT linked (Rpublic 2): main 48 agenda 11324922, sign-in sheet 11324907, allowance report 11324908, invitation letters; higher 42
agenda 11324959; higher 41 minutes 11324964 (so no 41 minutes link is possible yet).

## Content rules applied
- Higher 42: chair นายอมรศักดิ์ กิจธนานันท์ shown (the summary says he presided). The two rectors' councils, the universities,
  the AI products and the companies in the summary are not named ("ผู้แทนจากที่ประชุมของอธิการบดีมหาวิทยาลัย 2 กลุ่ม"). The
  self-check refuses those names.
- Main 48/49 and vocational 36: agenda only, from the notices; agencies named by position only, as in the notices.
- No praise or criticism.

## Checks (sandbox = live main 823fb68c + queued 275 + this item; applied twice: same tree e28f0e5e)
- legal_check (all new Thai + English text): STOP 0 · WARN 0
- site_check (3 Education pages; phone + PC): PASS · ux_guard: PASS · symbol_check: PASS · data_match: PASS (223 pages) · timeline: PASS
- read_check: only "file missing: /video-N/..." (expected)
- the self-check refuses the Education list's 1504 non-public refs

STATUS: READY

Generator: gen_300.py (from gen_275; REF=base302 = origin/main 823fb68c + item 275).
