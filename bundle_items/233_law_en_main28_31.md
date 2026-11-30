# 233_law_en_main28_31

Owner: thread "Site: Add Law and Justice committee". Asked by the bundle thread on 30 Nov 2569 at 01:20 UTC after bundle 64. The site check said "worth a look" (not blocking): phone /law/2569/ in English showed 42 lines in Thai, over the 40 threshold. Item number 233 is a proposal; renumber freely.

**One self-contained file**, with no payload folder. The English is embedded in the .sh.

## What was missing and why

The 42 lines were not only item 231's new card. They are all the main-committee card texts of meetings 28, 29, 30 and 31, which never had English. Each meeting has its headline, summary, agenda items, results, tags and share title. The page title "สรุปการประชุม ปี 2569" is also included. Meeting 31's new text (item 231) pushed the count from below 40 to 42.

## What the item does

- It edits law/2569/i18n-en.json only.
- It adds the 42 missing keys only. It never changes an existing value, and it keeps the key order and the compact format. It refuses to run if the file's format has changed.
- It is idempotent and uses no git and no network. It can run in any order with 232.

## English wording

The wording follows the existing Law page style, for example "Senate Committee on Laws and Justice, No. 31/2569 (25 November 2026, 13.00)", with Christian-era years through {n|ce}. Meeting numbers keep the Thai year.

- Complaints stay allegations: "the petitioner ... alleging ...; No finding has been made".
- No private persons or companies are named. AOT is "Airports of Thailand (AOT)".
- The chair is "Pol.Lt.Gen. Boonchan Nuansai", the same as the existing pages.
- Meeting 31 is described as agenda only: "The summary will be added after the Senate publishes it".

## Tests

Run on a fresh copy of hub main ec757c31 (bundle 64 live):
- Two runs. The first added 42 keys and the second was a no-op (+0).
- Playwright, iPhone 13, English mode on /law/2569/: `window.__i18nMissing` went from 42 to **0**. The page title reads "Senate Committee on Laws and Justice · Meeting summaries 2026 · ParliamentX".
- Legal check on all 42 English texts: STOP 0, WARN 0.
- Placeholders were checked key by key, with the same {n} set in Thai and English, and no Thai is left in the English.

The same 42 entries were also added to the shared archive/i18n/en.json, so that later rebuilds with add_missing.py keep them. That folder has been reverting, so this item is the reliable route.

STATUS: READY
