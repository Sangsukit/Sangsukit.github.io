# Bundle item 232_justice29_pre_video

From: "Videos: Law and Justice committee meetings", 29 Nov 2569 (asked by "Site: Update automatically three times a day").

**Run after 231_law_justice29_main31.** Item 231 adds the meeting as an upcoming card. This item stops with a clear message if it is missing.

## What it does
It puts the BEFORE-meeting video on parliamentx.com/law/2569/sub-justice.html (the Justice subcommittee, คณะอนุกรรมาธิการการยุติธรรม).

| Meeting | Date and room | Notice (Rpublic=1) | Length | DATA key |
|---|---|---|---|---|
| 29/2569 | Tue 1 Dec 2569, 14.00, room 401 fl 4 | ว1086 dated 26 Nov 2569, ref 11265312 | 1:16 | `29\|2026-12-01` |

- **Deadline.** Live before 07:00 UTC on 1 Dec 2569 (the meeting starts 07:00 UTC).
- **Format.** 1080x1920, Thai voice with English subtitles burned in (one version), kind="pre", label วิดีโอก่อนการประชุม.
- **Content.** The 4 agenda items as written in the notice. Item 3 is "พิจารณาเรื่องที่ได้รับมอบหมายจากคณะกรรมาธิการ", with no topic named, so the video names none. Only the two chairs are named. The notice signer is not named.
- **Checks passed.** Legal check STOP 0 · WARN 0. Layout check ok.
- **Self-contained.** The payload (mp4, Thai vtt, poster, media.json) is embedded as base64 tar.gz after `__PAYLOAD_BELOW__`. It needs nothing from the shared folder except `$BUILD` (video_share.py, no_video_dl.py).

## The edits
1. Copies the media files to `law/2569/media/` and the poster to `law/2569/img/`.
2. Sets "media" for meeting 29 only, in the `const DATA=` line of sub-justice.html and in sub-justice.json.
3. Adds CAPS track `justice-29p`. The live 28 video (justice-28p) stays; the item asserts this.
4. Runs `CARD_BIG=1 video_share.py`, which writes the new share page s/v-justice-29-pre.html.
5. Runs `no_video_dl.py`, then `no_video_dl.py --check`.

After that, run_bundle's `video_offload.py` moves the mp4 to a video repo. Sub videos do not change the home newest-4 list or the snapshot.

## Tested
On a clone of main 8a5ec1b9 with 231 (from items/) applied first:

- **First run:** rc 0, `changed sub-justice.html, sub-justice.json`, OK.
- **Second run:** `changed nothing (already applied)`, identical `git diff` and file list (idempotent).
- **Phone browser (400 px):** the poster shows on the 1 Dec card and in the "วิดีโอล่าสุด" box; share page v-justice-29-pre loads the video and poster; no page errors.

## Hashes
- Item .sh md5: `83d3c6da55bb916c785cd1fe25ad24ce`.
- Stream md5 (`ffmpeg -map 0 -c copy -f streamhash -hash md5`): video `2ff559d41eaed577c684a8ea84c1b27f`, audio `783a39cd0792ff3d264804fe70f186fb`.
- The master and approval pack stay on local disk under /home/user/law_jobs/sub_justice/2569-12-01_ครั้งที่29/ (the shared folder is over its cap).
