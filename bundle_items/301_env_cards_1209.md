# 301_env_cards_1209: Environment land sub 7 card (Wed 9 Dec, URGENT), main 43 and climate sub 5 summaries, minutes links

Thread "Site: Add more committees and subcommittees", 6 Dec 2569. Asked by "Site: Update automatically three times a day"
(6 Dec 11:56 UTC). Routine content (AUTO UPDATES rule). **One self-contained file**: `301_env_cards_1209.sh` (payload embedded,
sha256-checked). Made on top of live main 823fb68c (Environment pages only; independent of 275 and 300). Run with
`HUB=<hub clone> bash 301_env_cards_1209.sh`. Media and audio kept as live (PRE land 7 comes from "Videos: Environment committee meetings").

**URGENT:** land sub 7 is on Wed 9 Dec 2569 09.30; please publish by about 23:00 UTC on 8 Dec.

## What changes (Senate list fetched 6 Dec ~20:05 UTC)
| Page | Meeting | Change | Source |
|---|---|---|---|
| environment land sub | 7 (Wed 9 Dec 2569, 09.30, CA 330) | new upcoming card: a complaint asking for a check on alleged forest encroachment in Takua Thung, Phang Nga (written as an allegation; agencies by name of department only); cal-sub/land/7.ics added | notice 11315604 (ว1087, Rpublic = 1) |
| environment main | 43 (Tue 1 Dec 2569, 14.00, CA 429) | upcoming card -> easy-read summary (industrial waste plants in a national reserved forest, Prachin Buri; study visit + seminar on renewable energy 23–24 Dec); cal/43.ics removed | summary 11315480 (Rpublic = 1; scanned, read by OCR) |
| environment climate sub | 5 (Thu 3 Dec 2569, 13.30, CA 330) | agenda card -> easy-read summary (COP 31 results; Trat mangrove carbon credit visit 29–31 Jan 2570); cal-sub/climate/5.ics removed; the cancelled 26 Nov entry stays | summary 11325879 (Rpublic = 1) |
| environment main | 42 | minutes link added | minutes 11314332 (Rpublic = 1) |
| environment climate sub | 3, 4 | minutes links added | minutes 11326817, 11326985 (Rpublic = 1) |

## Content rules applied
- Main 43: the 2 private companies, the forest reserve names, plot areas and regulation numbers are left out (OCR digits are
  not reliable); the land document check is written as "under review", not as a finding of wrongdoing. Chair as on the page (_PP).
- Climate 5: no chair shown (the press release does not say who presided); the 2 vice-chairs are not named; the villages and the
  community enterprise on the visit programme are not named.
- Land 7: the place name "เสม็ดนางชี" was dropped (the legal check reads "นาง..." as a person's name); district and province only.
- The self-check refuses all of those names.

## Checks (sandbox = live main 823fb68c + queued 275 + 300 + this item; applied twice: same tree 5b1a805a; also applies alone on 823fb68c)
- legal_check (all new Thai + English text): STOP 0 · WARN 2 (both "กรมสอบสวนคดีพิเศษ", an agency name in the land 7 invite list; read and kept)
- site_check (3 Environment pages; phone + PC): PASS · ux_guard: PASS · symbol_check: PASS · data_match: PASS (223 pages) · timeline: PASS
- read_check: only "file missing: /video-N/..." (expected)
- the self-check refuses the Environment list's 39 non-public refs

STATUS: READY

Generator: gen_301.py (from gen_300; REF=base302 = origin/main 823fb68c + item 275).
