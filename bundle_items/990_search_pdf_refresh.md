# 990 search_pdf_refresh: weekly refresh of the PDF text search (6 Dec 2569)
Owner: thread "Site: Upgrade search into research engine". Weekly run per Sukit's "Go live, refresh weekly" (22 Nov 2569).
- Self-contained: 990_search_pdf_refresh.sh + 990_search_pdf_refresh_files/ (x/ + manifest_x.json). Code unchanged since item 118.
- Built on live hub 711b641d (6 Dec): 45 new official PDFs read; index now 2,595 PDFs (summary 1,098, minutes 483, doc 1,012,
  brief 2). x/ stays ~41 MB (2,051 files changed).
- Only touches $HUB/search/ (idx/x/, idx/manifest.json, index.html via the normal search rebuild). Second run: 0 changes.
- Tests: eval P@5 0.895 MRR 0.956 nDCG 0.91, zero tests flagged 2/2; PDF known-item 9/16 in top 10 (random phrase sample).
- Legal (legal_check text on all quotable summary text, after redact.py): STOP 6 = the same MOCKING false alarms reviewed for 118,
  WARN 33 (ROYAL/SELF_PROMOTION on official text). No new findings.
- Rollback: revert the hub commit (previous x/ comes back).

STATUS: READY
