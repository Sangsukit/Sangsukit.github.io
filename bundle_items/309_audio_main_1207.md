# 309 audio_main_1207: "ฟังสรุปนี้" voices for Health main 33, Environment main 43, Transport main 27

Owner: "Site: Update automatically three times a day". Made 7 Dec 2569 ~02:30 UTC from the live pages after bundle 72 (hub #120).

- HUB health/2569 index#33 -> audio/index-33-dd238304.mp3 (263.6 s). New (summary 11305061 went live in item 281).
- HUB environment/2569 index#43 -> audio/index-43-73963a0f.mp3 (214.4 s). New (summary went live in item 301).
- HUB transport/2569 index#27 -> audio/index-27-39d5afb6.mp3 (195.4 s), replaces index-27-15df2806.mp3. Re-record:
  only the first part changed ("ยังไม่มีนัดประชุมครั้งถัดไป..." -> "การประชุมครั้งถัดไป ครั้งที่ 28 ... นัดไว้แล้ว",
  card 28 went live in item 296); parts 2 and 3 reuse the 1 Dec takes (text checked identical).

Why: main-committee voices are recorded as soon as the summary is live (Sukit, 23 Nov). Hashes are those of the live
pages' read-aloud text (audio_needed.py on fresh clones of main after bundle 72), so the button plays them at once.

Voice: Nook, eleven_v4, one take per part. Health 33: 4 parts (3,056 credits); Environment 43: 3 parts (2,480);
Transport 27: 1 part (873). Total 6,409 credits.
Sound-only fixes added to say_audio.py CLEAN: "ส.ป.ก." is read "สอ ปอ กอ"; room "B1-2" is read "บี 1 ขีด 2"
(page text and hash unchanged). Health 33 part boundary moved so "เวลา 10 นาฬิกา ถึง 15 นาฬิกา" is one phrase (joined text identical).
Wording reviewed: same published texts (Rpublic 1), no private company or person named, deferential register.

Dry run on copies of the live health/environment/transport 2569 audio folders: entries set, mp3 copied, old Transport 27
mp3 removed, second run identical. Touches only hub health/2569/audio, environment/2569/audio, transport/2569/audio.
Independent of every other item. Note: Environment 43 will need its first part re-recorded once the main 44 card goes live.
Branch copy: ITEM_FILES can point at the _files folder from the carrier branch.

STATUS: READY
