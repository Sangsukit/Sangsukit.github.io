# Bundle item 266_commerce36_notice

STATUS: READY 1 Dec 2569 (routine content; no design change; Senate file Rpublic=1). Run after 234 (live). Item 267 (36 PRE video) runs after this.

**What it does.** Adds the Commerce and Industry main meeting 36 upcoming card on parliamentx.com/commerce/2569/:
Tuesday 8 December 2569, 10.00, ห้องประชุมกรรมาธิการ CA 330 ชั้น 3 อาคารรัฐสภา, chair นายวิวรรธน์ ไกรพิสิทธิ์กุล (ประธานคณะกรรมาธิการ).
Source: the Senate meeting notice ref 11293497 (letter สว (กมธ ๑) ๐๐๐๙/ว๑๐๗๘, 30 Nov 2569), Rpublic=1, plus the Senate's online agenda link.
Agenda shown: 3.1 progress of the subcommittees and working groups; 3.2 the complaint asking for a review of the halal food
certification system and an alternative system under state oversight, with the complainant invited to the meeting.

**Files changed (surgical).** commerce/2569: index.html (DATA, SHARE_V, EZ.cal, UPDATED lines), meetings.json, s/36.html +
img/s/36-*.jpg + img/s/qr-36.svg, cal/36.ics, i18n-en.json (4 keys), m/36.html (and the next-link on m/35.html) via meeting_pages.py.
Hub i18n-en.json: 1 key added (the 36 headline, for the home upcoming card). Nothing else changes.

**Legal and reputation check.** Agenda only, from a public notice. The complainant is not named. The complaint is written as a request
under consideration, not as a finding. No judgement on any person or organisation. Full titles used. Meets the committee-meeting law
reference (cl.104: only what the Senate has published).

**Tests (origin/main f7561ee0, run twice, idempotent).** data_match PASS (209 pages, 0 differences); no new missing English keys
on commerce/2569/, m/36.html, s/36.html (the page-title line and home Hot Topic lines are pre-existing); phone render of #read-36,
m/36.html and s/36.html: notice link present, no JS errors.

**md5** 266_commerce36_notice.sh 04e0548ee6e1b95238e611ee529d7c0e
