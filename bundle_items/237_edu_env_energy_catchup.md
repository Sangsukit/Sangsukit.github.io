# 237_edu_env_energy_catchup: Education, Environment and Energy catch-up after the 25-29 Nov stop

Thread "Site: Add more committees and subcommittees", 29 Nov 2569. Asked by "Site: Update automatically three times a day"
(29 Nov 20:16 UTC). Routine content (AUTO UPDATES rule). **One self-contained file**: `237_edu_env_energy_catchup.sh`
carries its payload (base64 tar.gz at the end, sha256-checked before use). Made on top of live main 8a5ec1b9.
Run with `HUB=<hub clone> bash 237_edu_env_energy_catchup.sh`. Never touches "media" or "audio", so the video items
238 (Education), 239 (Environment) and 240 (Energy) can merge into these cards after it, and a re-run keeps their videos.

## What changes (Senate lists fetched 29 Nov ~20:20 UTC; Rpublic = 1 documents only)
| Page | Meeting | Change | Source |
|---|---|---|---|
| education main | 47 (Wed 25 Nov) | now held: past wording, "summary to come", agenda from the notice | notices 11216064, 11216302 |
| education main | 48 (Wed 2 Dec) | new upcoming card: 10.30, CA 426 floor 4 + online; agenda 3.1 OECD education readiness (Permanent Secretaries of MOE and MHESI or their representatives invited), 3.2 subcommittee results; calendar file, share card | notice 11254742 (ว1203, 25 Nov) |
| education sub-higher | 41 (Mon 23 Nov) | now held, summary to come | notices |
| education sub-higher | 42 (Mon 30 Nov) | new date card (no documents yet) | Senate list |
| education sub-vocational | 35 (Wed 25 Nov) | now held, summary to come | notices |
| environment main | 41 (17 Nov) | docs only: minutes link | minutes 11274433 |
| environment main | 42 (Tue 24 Nov) | summary: (1) the ginger-farming complaint in Chai Prakan, with the history of the planned Doi Wiang Pha National Park boundary; (2) arsenic monitoring in the Kok, Sai, Ruak and Mekong rivers (PCD, Department of Health, Department of Agriculture, Customs); next meeting 1 Dec. Complaint marked as an allegation | summary 11274504 |
| environment main | 43 (Tue 1 Dec) | new upcoming card: 14.00, CA 429 floor 4; agenda 3.1 subcommittee work, 3.2 Prachin Buri flooding and water pollution from an industrial waste disposal plant in a national reserved forest (Department of Lands, Royal Forest Department, ALRO invited). No company named | notice 11274345 (ว1070, 27 Nov) |
| environment sub-climate | 5 (Thu 26 Nov) | stays cancelled; its notice link is dropped (the Senate removed that file, so the link was 404) | Senate list |
| environment sub-climate | 5 (Thu 3 Dec) | new upcoming card 5\|2026-12-03: 13.30, CA 330 floor 3; agenda: climate policy after COP 31; says it replaces the cancelled 26 Nov meeting | letter ว1053, ref 11274014 |
| environment sub-water | 5 (Thu 26 Nov) | now held, summary to come (its video stays) | notice |
| energy main | 51 (17 Nov) | summary: SMR technology heard from "a nuclear technology company from Japan" (not named), the price-structure sub's timetable, the community waste power plant draft (tipping fee 500 baht/t, about 4.58 baht/unit; 34 FiT projects, up to 282.98 of 400 MW), the bamboo energy-crop report. No persons, companies or sub chairs named | summary 11254543, minutes 11265092 |
| energy main | 52 (Tue 24 Nov) | now held: agenda from the agenda paper (subcommittee progress, Phuket City Municipality waste plant visit report); private companies in that paper not named | agenda 11275017 |
| energy main | 53 (Tue 1 Dec) | new date card (no documents yet) | Senate list |
| energy sub-altlaw | 17 (24 Nov), 18 (2 Dec) | 17 held date only (its agenda is Rpublic 2, no link); 18 date card | Senate list |
| energy sub-waste | 8 (16 Nov), 9 (25 Nov) | 8 no longer shown as upcoming; 9 new, held, date only (its notice is Rpublic 2, no link) | Senate list |

Also: each main page's SUBS tab line (fresh fetch date and links), share cards and calendar files for the cards above
(calendar files of past meetings removed), and 29 English lines (i18n-en.json, add only). Nothing else changes; the
generator refused every difference outside the targets. Skipped as asked: altlaw 13-17 papers (all Rpublic 2).

## Checks (sandbox = live main 8a5ec1b9 + this item; applied twice: same tree d941e8b9; also the same tree whether item 223 runs before or after)
- site_check (9 pages, phone + PC): PASS · ux_guard: PASS · symbol_check: PASS
- data_match: PASS (223 pages, 0 differences) · read_check: only "file missing: /video-N/..." (expected in the sandbox)
- timeline_check (9 pages): PASS
- the self-check refuses all 1,951 non-public refs from the three committees' lists, and any of the names Hitachi,
  GE Vernova, Rosatom, Bangchak or Kasikorn on the Energy page
- legal_check (all new Thai and English text): STOP 0, WARN 2, both read and kept: (1) "5 cases" of forest encroachment
  in the already-live main 41 text (police statement, nobody named; only its minutes link changes); (2) the official agenda
  title "illegal imports of plastic and electronic waste" on water 5 (Senate wording, nobody named)

STATUS: READY

Generator: gen_237.py (from gen_221; REF=live63 = origin/main 8a5ec1b9).
