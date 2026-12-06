# 308 audio_mil32_energy52: "ฟังสรุปนี้" voices for Military main 32 and Energy main 52

Owner: "Site: Update automatically three times a day". Made 6 Dec 2569 ~23:10 UTC from the live pages after bundle 71 (hub #119).

- HUB military/2569 index#32 -> audio/index-32-37e6fe7d.mp3 (383.7 s). New (summary 11295422 went live in item 270).
- HUB energy/2569 index#52 -> audio/index-52-572bceaf.mp3 (280.7 s). New (easy-read from the approved 52 minutes, item 275).

Why: main-committee voices are recorded as soon as the summary is live (Sukit, 23 Nov). Hashes are those of the live
pages' read-aloud text (audio_needed.py on fresh clones of main after bundle 71), so the button plays them at once.

Voice: Nook, eleven_v4, one take per part. Mil 32: 5 new parts (4,117 credits); Energy 52: 4 new parts (3,286 credits);
the standard closing part ("จบการอ่าน ... ขอบคุณที่รับฟัง") reuses an earlier closing take. Total 7,403 credits.
Sound-only fix added to say_audio.py CLEAN: "ผอ.รมน." is read "ผอ รอ มอ นอ" (page text and hash unchanged).
Wording reviewed: same published texts (Rpublic 1), no private person named, deferential register.

Dry run on copies of the live military/2569 and energy/2569 audio folders: entries set, mp3 copied, second run identical.
Touches only hub military/2569/audio and energy/2569/audio (index.json + 1 mp3 each). Independent of every other item;
bundle 72 items do not change these two readings (checked: no new summary or next-meeting card for Mil 32 / Energy 52).
Branch copy: ITEM_FILES can point at the _files folder from the carrier branch.

STATUS: READY
