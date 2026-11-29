# 238_edu_main48_pre: Education main 48 PRE video (Wed 2 Dec 2569)

Thread "Videos: Education committee meetings", 29 Nov 2569. Asked by "Site: Update automatically three times a day"
(29 Nov 20:16 UTC). Routine video content (VIDEO AUTO-APPROVAL + AUTO UPDATES). Renumber freely.

**Apply after site item 237** (it adds the main 48 date card). On a hub without that row the script stops with
"meeting 48|2026-12-02 not on the page" before any page text changes (only the new media files may be left in place).

## Video (1080x1920, Thai voice + English subtitles burned in, one version, kind pre)
| Page | Meeting | Kind | Length | Source (Rpublic = 1) |
|---|---|---|---|---|
| education/2569 (main) | 48 (Wed 2 Dec, 10.30, CA 426 + Zoom) | pre | 2:37 | notice 11254742 (ว๑๒๐๓, 25 Nov 2569); background: summary 45 + notice 47 |

Agenda shown: 3.1 OECD education-readiness study, inviting the Permanent Secretaries of MOE and MHESI (or representatives);
3.2 results of the 3 subcommittees. Meeting 47 has no published summary yet, so the video only says KPI and NESDC were
invited to 47 (from its notice), with no outcome. Speaker documents (Rpublic 2) not used; notice signer not named.

## What the script does
Copies v48pre.mp4 + v48pre.th.vtt (education/2569/media/) and poster48pre.jpg (education/2569/img/) from
`238_edu_main48_pre_files/media/` next to it; replaces only "media" of meeting 48 in the DATA line and meetings.json;
adds the CAPS track 48p; video_share.py (CARD_BIG=1) + no_video_dl.py; home newest-4 video list + Education 2569 snapshot "v";
then video_offload.py + video_host_check.py (needs archive/video_repos/ACTIVE, as earlier video items).
Other live videos are untouched. No git, no network.

## Checks
- Layout check "layout ok (7 ฉาก)", legal_check STOP 0 · WARN 0 (copy in `_files/legal/`), source-pack PDF made.
  Chair named with official title and Senate photo; no presenters, private people or document signers named.
- Voice: 3 scenes newly recorded (one take each, 1,026 credits); 4 scenes reuse the 47 PRE takes (identical wording).
- Sandbox = hub main 8a5ec1b with the 48 row simulated (item 237 not readable yet): without the row the
  script stops before any page text changes; clean run changed education/2569/index.html + meetings.json + home index.html,
  added mp4/vtt/poster + share card image and remade 29 share pages; a second run changed 0 files; row 48 shows its pre
  video, 46/47 videos unchanged. Offload not run in the sandbox; please let run_bundle do it as usual.
- video_share.py regenerates the Education share pages without the SEO/description layers, same as earlier Education
  video items; run_bundle's usual post-steps (seo etc.) put them back. Please run site_check.sh --quick on the whole site.

Payload md5 (`cd 238_edu_main48_pre_files && find . -type f | sort | xargs md5sum | md5sum`): see the handover message.

STATUS: READY
