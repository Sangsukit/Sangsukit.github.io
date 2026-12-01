# 270_mil_main32_summary

STATUS: READY

Thread: "Site: Build Military committee archive". Asked by the 3x-daily routine on 1 Dec 2569, which reserved number 270.

## What it does

A Military 2569 update that only changes data, with no design change. It runs surgically on live `military/2569/`. Both Senate documents have Rpublic=1.

| Meeting | Date | Document | Change |
|---|---|---|---|
| Main committee 32 | Tue 24 Nov 2569 | press summary ref 11295422 | Upcoming card becomes an easy-read summary (chair นายสมบูรณ์ หนูนวล). Live pre video kept. |
| Main committee 30 | Thu 12 Nov 2569 | minutes ref 11295402 | Minutes link added; summary text unchanged; pre and post videos kept. |

Files touched:

- `index.html` and `meetings.json`: meetings 30 and 32 swapped with live `media` kept; SHARE_V for 30/32, EZ.cal, TL, UPDATED.
- `i18n-en.json`: 21 English lines, added only (Gregorian years).
- `s/32.html` with a new share card and QR.
- `meeting_pages.py` refreshes `m/32.html` and `m/30.html`.

Self-contained: payload embedded as base64 tar.gz after `__PAYLOAD_BELOW__`. Needs `$HUB`; no git or network calls.
Item 271 (main 32 POST video, video thread) runs after this one.

## Content and legal

- Easy-read and respectful. The southern border proposals are described as proposals sent on to the ISOC Director, with no judgement.
- No private person, complainant, contact detail, staff name or signatory.
- The frigate item is at overview level ("procurement and the ships' weapon systems"); the source's wording about problems is not repeated.
- `legal_check.py` on Thai and English text: STOP 0, WARN 0.

## Tests

On a worktree of origin/main at 823fb68c:

- Run 1 changed 3 data files plus the share and meeting pages. Run 2 changed 0 files; diff md5 identical.
- `data_match`: PASS (209 pages, 0 differences).
- Phone check (iPhone 13), Thai and English: #read-32, #read-30 and m/32. Summary and minutes links show; no JS errors.

## After live

The 3x-daily routine records the listen voice for main 32.
