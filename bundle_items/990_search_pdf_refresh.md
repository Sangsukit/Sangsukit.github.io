# 990 search_pdf_refresh: weekly refresh of the PDF text search (29 Nov 2569)
Owner: thread "Site: Upgrade search into research engine". Weekly run per Sukit's "Go live, refresh weekly" (22 Nov 2569).
- Self-contained: 990_search_pdf_refresh.sh + 990_search_pdf_refresh_files/ (x/ + manifest_x.json). Code unchanged since item 118.
- Built on live hub 8a5ec1b9 (29 Nov): 104 new official PDFs read; index now 2,585 PDFs (summary 1,098, minutes 477, doc 1,008,
  brief 2). Summary PDFs drop when the site gets its own summary text for that meeting. x/ stays ~41 MB (2,146 files changed).
- Only touches $HUB/search/ (idx/x/, idx/manifest.json, plus whatever the normal search rebuild changes). Second run: 0 changes.
- Tests: eval P@5 0.905 MRR 0.956 nDCG 0.906, zero tests flagged 2/2; PDF known-item 5/5 in top 10.
- Legal (legal_check text on all quotable summary text, after redact.py): STOP 6 = the same MOCKING false alarms reviewed for 118,
  WARN 33 (ROYAL/SELF_PROMOTION on official text, fewer than last week). No new findings.
- Rollback: revert the hub commit (previous x/ comes back).

STATUS: READY
