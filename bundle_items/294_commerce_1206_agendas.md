# Bundle item 294_commerce_1206_agendas (also covers item 307)

STATUS: READY 6 Dec 2569 (routine content; links only; no design or text change; every Senate file Rpublic=1). Run after bundle 71.

**What it does** on parliamentx.com/commerce/2569/:
- Main 36 (Tue 8 Dec 2569, 10.00, CA 330): adds the agenda PDF ref 11325364 (ระเบียบวาระ). The card's agenda wording already matches
  it (3.1 subcommittee and working-group progress; 3.2 the halal certification complaint, complainant invited), so no wording change.
  Items in agenda part 1 (announcements, incl. a foreign embassy letter about a private company) are not put on the card.
- SME / government-market sub 19 (Tue 1 Dec, 10.00, CB 311): adds the agenda PDF ref 11325447.
- Industry sub 18 (Mon 16 Nov): item 307. The Senate replaced the notice: link 11175313 -> 11294026. Same letter ว1024 of 13 Nov,
  word for word (date, time, room, online meeting, agenda unchanged), so no text change.

**Files changed (surgical).** commerce/2569: index.html (DATA, SUBS, UPDATED), meetings.json, sub-smegov.html/.json,
sub-industry.html/.json (DATA, UPDATED), m/36.html, m/smegov-19.html, m/industry-18.html via meeting_pages.py. Timeline and
calendar lines are left as live. Videos and listen audio untouched.

**Legal and reputation check.** Links to public Senate documents only; no names added; no judgement on anyone.

**Tests (origin/main 711b641d, run twice, idempotent).** data_match PASS (209 pages, 0 differences); phone render of #read-36,
m/smegov-19.html, m/industry-18.html shows the new links, no JS errors.

**md5** 294_commerce_1206_agendas.sh 2f2bd9edf8a04486d4fdc31f06a82bff
