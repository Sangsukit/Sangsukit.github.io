# Video repos (parliamentx.com/video-N/)

Thread "Site: Move videos to a separate video site" (13 Nov 2569). Plan and numbers: PLAN.md.

## How it works
- The main site (Sangsukit/Sangsukit.github.io = parliamentx.com) must stay under GitHub Pages' 1 GB. Videos live in
  public repos Sangsukit/video-1, video-2, ... (list + fill order: repos.json, cap 900 MB each). Because parliamentx.com
  is the main site's custom domain, each is served at https://parliamentx.com/video-N/ automatically (same origin).
- A video keeps its path: labour/2569/media/v25.mp4 -> /video-1/labour/2569/media/v25.mp4.
- Builds and bundle items need NO change: they keep writing media/vNN.mp4 + relative links in the main site.
  run_bundle.sh runs build/video_offload.py LAST (after seo.py): it moves every linked .mp4 into the video repo clone at
  /home/user/video-N, rewrites links (page data + share pages -> "/video-N/...", og:video/contentUrl -> full address),
  drops unlinked leftovers, and makes one local commit per changed video repo. The main site's .gitignore has *.mp4,
  so a video can never slip back into the main repo.
- build/video_host.py: helpers used by video_share.py and seo.py (find the file in the clone, build addresses).
- check/video_host_check.py (in site_check.sh): no .mp4 in the main site, no relative video links, every /video-N/ link
  exists in its clone, main site and each video repo under 950 MB; warns when the last video repo passes 800 MB.

## Bundle thread: publishing order (videos FIRST)
1. Attach every video repo with push access (add_repo Sangsukit/video-N, access push) and clone to /home/user/video-N
   (git clone https://github.com/Sangsukit/video-N /home/user/video-N). video_offload.py stops if a clone is missing.
2. run_bundle.sh as usual (it ends with the offload step). site_check.sh links the clones into its test root.
3. For each video repo with new commits: push branch claude/<thread branch>, PR, merge. Wait until that repo's
   "pages build and deployment" run is green (actions/runs) BEFORE merging the main site PR, so no page ever links a
   video that is not live yet.
4. Merge the main site PR as usual.

## When the last video repo passes 800 MB: Sukit creates the next one (guide him one step at a time)
1. Open https://github.com/new (signed in as Sangsukit).
2. Repository name: video-N (next number). Public. Turn ON "Add README". Create repository.
3. In the new repo: Settings -> Pages -> Build and deployment -> Source "Deploy from a branch" -> Branch "main",
   folder "/ (root)" -> Save. Leave "Custom domain" empty (it follows parliamentx.com).
4. Claude: add {"name": "video-N", "cap_mb": 900} to repos.json, push repo_skeleton/ files (.nojekyll, index.html,
   404.html, README.md, ok.txt) via PR, check https://parliamentx.com/video-N/ok.txt answers "ok".
Videos already hosted never move again, so old links keep working.

## Share cards and listen voices (media repo, since item 310, 7 Dec 2569)
- The repo marked `"media": true` in repos.json (video-3) also holds every share-card picture (`<site>/<year>/img/s|share|v/*.jpg`)
  and listen-button voice (`<site>/<year>/audio/*.mp3`) under the same path. build/media_offload.py moves them; run_bundle.sh
  runs it after every bundle once the flag is set. Only files a page, og tag or audio/index.json names are moved.
- The main site keeps a 0-byte placeholder at each moved path. Build tools (share.py, link_share.py, video_share.py,
  say_audio.py, audio_needed.py) only check that the file exists, so nothing is redrawn or re-recorded. Never "fix" a 0-byte jpg/mp3.
  New or redrawn cards and new voices get new hashed names, so they are moved on the next bundle.
- Links: og/share image URLs become https://parliamentx.com/video-3/<path>; audio/index.json entries get "u": "/video-3/<path>"
  and pages play `rec.u||rec.f` (build/easy_layer.html).
- check/video_host_check.py (in site_check.sh) fails the publish if a placeholder has no hosted copy, a page names a
  placeholder, a /video-N/ link or "u" points at a missing file, or a page still plays `rec.f` where "u" exists.
- Publishing order is the same as for videos: push + merge video-3, wait for its Pages run to go green, THEN the hub PR.
- When video-3 passes about 800 MB: Sukit creates the next repo (steps above); add `"media": true` to it as well and KEEP the
  flag on video-3 (hosted files stay where they are; new moves go to the first media repo with room).
- Backups of the files changed for this: *.before_media in this folder.
