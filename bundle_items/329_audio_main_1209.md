# 329 audio_main_1209: "ฟังสรุปนี้" voices for Labour main 32, Commerce main 36, Education main 48, Energy main 52

Owner: "Site: Update automatically three times a day". Made 9 Dec 2569 ~09:45 UTC from the live pages after bundle 76 (hub #124).

- HUB labour/2569 index#32 -> audio/index-32-da334263.mp3 (295.3 s). New (summary 11348603 went live in item 334, bundle 76).
- HUB commerce/2569 index#36 -> audio/index-36-ea752086.mp3 (274.7 s). New (summary went live in item 319, bundle 75;
  recorded after the main 37 card went live in item 332, so the "ครั้งถัดไป ... นัดไว้แล้ว" line is already in it).
- HUB education/2569 index#48 -> audio/index-48-a9175729.mp3 (323.3 s). New (summary went live in item 326, bundle 75).
- HUB energy/2569 index#52 -> audio/index-52-5b54d1ff.mp3 (317.0 s), replaces index-52-572bceaf.mp3. Re-record: the official
  summary 11348879 changed the page text in item 336 (bundle 76); parts 2-5 re-recorded, part 1 reuses the 6 Dec take
  (text checked identical).

Why: main-committee voices are recorded as soon as the summary is live (Sukit, 23 Nov). Hashes are those of the live
pages' read-aloud text (say_audio.py jobs on a fresh clone of hub main after bundle 76), so the button plays them at once.

Voice: Nook, eleven_v4, one take per part. Labour 32: 4 parts (3,437 credits); Commerce 36: 4 parts (3,212);
Education 48: 5 parts (3,773); Energy 52: 4 of 5 parts (3,042). Total 13,464 credits.
Sound-only fixes added to say_audio.py CLEAN (page text and hash unchanged): "สสว." (which the page engine turns into
"ส" + "สมาชิกวุฒิสภา") is read "สอ สอ วอ"; "คบต." -> "คอ บอ ตอ"; e-GP, PCB, PCBA, GPU, CI read letter by letter;
"รุ่นที่ 3+" -> "รุ่นที่ 3 พลัส".
Wording reviewed: same published texts (Rpublic 1), no private company or person named, deferential register.

Dry run on copies of the live labour/commerce/education/energy 2569 audio folders: 4 entries set, mp3s copied, old Energy 52
mp3 removed, second run identical (folder md5 unchanged). Touches only hub labour/2569/audio, commerce/2569/audio,
education/2569/audio, energy/2569/audio. Independent of every other item. run_bundle's media offload moves the mp3s to video-3.
Note: Commerce 36 stays valid until its page text changes again; Energy 52 likewise.
Branch copy: ITEM_FILES can point at the _files folder from the carrier branch.

STATUS: READY
