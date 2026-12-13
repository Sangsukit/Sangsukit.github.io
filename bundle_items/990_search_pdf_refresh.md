# 990 search_pdf_refresh: weekly refresh of the PDF text search (12 Dec 2569 run, built 13 Dec)
Owner: thread "Site: Upgrade search into research engine". Weekly run per Sukit's "Go live, refresh weekly" (22 Nov 2569).
- Self-contained: 990_search_pdf_refresh.sh + 990_search_pdf_refresh_files/ (x/ + manifest_x.json). Code unchanged since item 118.
- Built on live hub 27e6a97f (13 Dec): 85 new official PDFs read (11 scanned, 0 errors); index now 2,611 PDFs (summary 1,098,
  minutes 490, doc 1,021, brief 2). x/ stays ~41 MB (2,056 files changed).
- Only touches $HUB/search/ (idx/x/, idx/manifest.json, index.html via the normal search rebuild). Tested on a fresh copy of
  live hub 27e6a97f: x/ identical to the built one, manifest differs only in build time; second run: 0 changes.
- Tests: eval P@5 0.895 MRR 0.956 nDCG 0.911, zero tests flagged 2/2; PDF known-item 4/9 in top 10 (random phrase sample).
- Legal (legal_check text on all quotable summary text, after redact.py): STOP 6 = identical to last week (the same MOCKING
  false alarms reviewed for 118), WARN 33 (ROYAL/SELF_PROMOTION on official text). No new findings.
- Rollback: revert the hub commit (previous x/ comes back).

STATUS: READY
