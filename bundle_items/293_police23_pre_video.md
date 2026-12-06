# Bundle item 293_police23_pre_video

From: "Videos: Law and Justice committee meetings", 6 Dec 2569 (asked by "Site: Update automatically three times a day").

**Run after 292 (Law site thread).** Item 292 adds police subcommittee meeting 23 as an upcoming card. This item stops with a clear message if the card is missing.

## What it does
It puts the BEFORE-meeting video on parliamentx.com/law/2569/sub-police.html (the Police subcommittee, คณะอนุกรรมาธิการการตำรวจ).

| Meeting | Date and room | Notice (Rpublic=1) | Length | DATA key |
|---|---|---|---|---|
| 23/2569 | Wed 9 Dec 2569, 10.00, room 401 fl 4 | ว1105 dated 3 Dec 2569, ref 11323098 | 1:25 | `23\|2026-12-09` |

- **Deadline.** Live by about 23:00 UTC on 8 Dec 2569 (the meeting starts 03:00 UTC on 9 Dec).
- **Format.** 1080x1920, Thai voice with English subtitles burned in (one version), kind="pre", label วิดีโอก่อนการประชุม.
- **Content.** The 4 agenda items. Item 3 is a complaint about a company's business: the video says "a private company" and does not name it, and labels it on screen as the complainant's allegation, not a finding. The invitee is named by position only (ผู้บังคับการปราบปรามการกระทำความผิดเกี่ยวกับอาชญากรรมทางเศรษฐกิจ หรือผู้แทน). Only the two chairs are named; the notice signer is not.
- **Checks passed.** Legal check STOP 0 · WARN 0. Layout check ok.
- **Self-contained.** The payload (mp4, Thai vtt, poster, media.json) is embedded as base64 tar.gz after `__PAYLOAD_BELOW__`. It needs only `$BUILD` (video_share.py, no_video_dl.py).

## The edits
1. Copies the media to `law/2569/media/` and the poster to `law/2569/img/`.
2. Sets "media" for meeting 23 only, in the `const DATA=` line of sub-police.html and in sub-police.json.
3. Adds CAPS track `police-23p`. The live 22 video stays; the item asserts this.
4. Runs `CARD_BIG=1 video_share.py` (new share page s/v-police-23-pre.html), then `no_video_dl.py` and `--check`.

run_bundle's `video_offload.py` then moves the mp4 to a video repo. Sub videos do not change the home newest-4 list.

## Tested
Item 292 was not in items/ yet, so I tested on main 711b641d with a stand-in card for meeting 23 (a copy of the 22 card, no media):

- **Without the card:** stops with "run item 292 (Law site thread) first".
- **First run:** rc 0, OK. **Second run:** changed nothing, identical diff and file list.
- **Phone browser (400 px):** poster on the card and in "วิดีโอล่าสุด"; share page v-police-23-pre loads the video and poster; no page errors.

## Hashes
- Item .sh md5: `fbb1ceace37814c8cb5277c927678c7c`.
- Stream md5 (video, audio): `2a148ff651837844730be47c08cdb242 589a4ad986dd870c5bae88bef99cbfc6 `.
- Master and approval pack on local disk under /home/user/law_jobs/sub_police/2569-12-09_ครั้งที่23/.
