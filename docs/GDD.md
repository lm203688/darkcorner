# Game Design Document - Compile Errors: Dark Corner (Book 14)

## 1. Identity

- Series: Compile Errors: Volume II, Book 14.
- Title: Compile Errors: Dark Corner.
- Installment theme: a blueprint-lit night floor; deep navy grid, brass cut walls, warm amber lamps, cream paper notes.
- Bundle ID: com.lixing.compileerrorsdarkcorner.
- SKU: darkcorner-ios-001.
- Platform target: iPhone and iPad, portrait, iOS 16.0+, Godot 4.8, Xcode 27 / iOS 27 SDK for the archive.
- Business model: premium paid game, planned USD 2.99, no ads, no in-app purchases, no account, no network, English only.
- Supply: all App Store territories except China mainland.
- Save file: user://dark_corner_save.json.
- Current stage: M1 playable prototype complete and locally verified. Not yet submitted to App Store Connect.

## 2. Puzzle family choice

Books 01 through 13 used: seven-segment stroke toggles, date zero padding, odd-coin search, token repair, wheel ciphers, dish diffusion, mirror light paths, skyscrapers, tents and trees, Shizaku, missing-zero subset sums, row-rotation column sums and Futoshiki.

Book 14 needed a new family that is not a Latin-square reskin and not a grid-shading rule variant. Chosen family: Akari, also known as Light Up. A floor is a square grid of open cells and cut walls. Each numbered wall states exactly how many lamps touch it; lamps send light along open rows and columns until a wall; lamps may not touch; every open square must be lit. Tapping an open square toggles one lamp on or off.

Rejected alternatives: Hashi bridges (edge hit targets and crossing geometry complicate a one-tap phone interaction), Star Battle (irregular region partitioning made unique generation slower and less predictable), and plain Latin-square variants (already used through Book 13). Akari has a one-tap verb, instantly visible cause and effect as a lamp lights a row and column, and distinct wall-numbers versus open-floor reading.

## 3. Core rules

- Grid size N is 5, 6 or 7.
- Wall encoding: walls[r*N+c] is -1 for open floor or 0..4 for a wall. A wall value 0 is a blank cut wall with no touching lamps; values 1..4 must equal the number of adjacent open cells that hold a lamp.
- A floor is passed when `is_solved` confirms: no wall holds a lamp, no two lamps share an edge, every wall has exactly its clue count, and every open cell is lit by a lamp in its own cell or along an uninterrupted row/column ray.
- Tap verb: `toggle_cell` flips an open cell 0 -> 1 -> 0. Walls refuse taps and cost no tap.
- Opening: all open cells start without lamps. Par is the number of lamps in the stored unique solution, so par also equals the minimum number of taps.
- Budget: par + 8. Taps count every toggle, including turning a lamp off. UNDO reverses the last toggle and refunds one tap. RESTART returns the opening floor.
- Rating: taps <= par is CLEAN LIGHT; par+1 through par+4 is WORKING LIGHT; par+5 through par+8 is HEAVY LIGHT.
- Failure: when taps reach budget without a solved floor, the floor locks into TAPS SPENT until UNDO refunds a tap or RESTART clears the run.
- HINT: first row-major open cell whose lamp state differs from the stored solution, reported as `ROW r COL c: ADD A LAMP.` or `ROW r COL c: REMOVE THIS LAMP.`; costs no tap and never moves a lamp.
- Message line: `first_conflict` reports A LAMP CANNOT SIT ON A WALL, TWO LAMPS TOUCH AT ROW r COL c, WALL ROW r COL c: k LAMPS, NEEDS n, ROW r COL c IS STILL DARK, or NO CONFLICT YET.

## 4. Content structure

- 90 campaign floors in 6 chapters of 15.
- 8 Press Notes opened by lighting floors 1, 16, 31, 46, 61, 76, 79 and 90.
- 366 daily floors keyed MM-DD including 02-29, alternating 6x6 and 7x7 from deterministic seeds.
- Data file: app/data/levels.json, 124,521 bytes.

| Chapter | Name | Size | Walls density | Lamps | Notes |
|---|---|---|---|---|---|
| I | The Margin Lamp | 5x5 | 0.43 | 5-7 | Warm-up; first light on the 5x5 margin |
| II | The Reading Dark | 5x5 | 0.37 | 5-8 | Fewer numbered wall clues |
| III | The Fuse Table | 6x6 | 0.43 | 6-9 | First six-by-six floors |
| IV | The Switchyard | 6x6 | 0.37 | 7-9 | More open rooms and longer rays |
| V | The Night Gallery | 7x7 | 0.42 | 8-12 | First seven-by-seven floors |
| VI | The Last Circuit | 7x7 | 0.36 | 9-13 | Longest rays and densest final floors |

## 5. M1 verification evidence

### 5.1 Generator and independent solver

- tools/gen_levels.py builds random wall layouts, grows a valid covering lamp set, prunes redundant lamps, derives wall clues from that set, and accepts only when its propagation solver proves exactly one valid lamp placement including optional extra lamps.
- The generator solver was hardened after an early audit found a second solution containing a redundant lamp in a covered cell. The final solver branches over remaining unknown cells after all squares are lit, so extra non-touching lamps count as distinct answers and are rejected.
- tools/verify_levels.py is a separate checker that never imports the generator. It uses a direct open-cell branch search with immediate adjacency, wall upper-bound and final coverage checks, re-checking all rules and par/budget.
- Verified result: `VERIFY OK: campaign 90/90 unique, daily 366/366 unique, notes 8, chapters 6`.
- Campaign shapes: 5x5 count 30 lamps 5-8 avg 6.1; 6x6 count 30 lamps 6-9 avg 7.8; 7x7 count 30 lamps 8-13 avg 10.8.
- Daily shapes: 6x6 count 183 lamps 7-12 avg 8.4; 7x7 count 183 lamps 9-14 avg 11.3.
- Chapter bulbs (min/max/avg): I 5-7/5.9; II 5-8/6.4; III 6-9/7.5; IV 7-9/8.1; V 8-12/10.3; VI 9-13/11.4. Numbered walls average 8.1, 6.7, 10.8, 9.9, 14.8, 13.5.

### 5.2 Godot rule tests

- tests/test_rules.gd runs 95,936 assertions with 0 failures.
- Coverage: all 456 floors for shape, wall encoding, stored solution, par, budget, opening, first lamp hint, toggling involution and wall refusal; every floor's touching-lamp branch, extra lamp, removed lamp, hint removal action and conflict reporting; synthetic wall-lamp, touching, wall underfill, wall overfill and dark-cell branches; hint-only solve path on boundary floors at par; rating boundaries; progress helpers.

### 5.3 Godot UI smoke

- tests/smoke_ui.gd runs 8,846 assertions with 0 failures using real pointer events through `_pointer_down`.
- Coverage: fonts and data; first-run coach and one-tap start; floor 1 wall tap refusal, lamp toggle, UNDO refund, HINT, RESTART and pointer solve at par; budget exhaustion lock, UNDO rescue and RESTART; title, floor index chapter tabs, manual, notes locked/open pages, note detail, settings sound toggle; daily 2026-12-31 pointer solve and seal; all 90 campaign floors solved end-to-end by pointer taps at CLEAN LIGHT; every registered button and every tappable cell at least 44 logical pixels, inside the viewport and pairwise non-overlapping on checked screens.

### 5.4 Screenshots and quality gate

- 14 deterministic captures at each of 360x640, 360x780 and 480x640 (42 total), all inspected by eye from contact sheets: title, coach, floor 1 fresh, floor 8 midway, floor 8 solved, floor 16 chapter 2, floor 61 chapter 5, floor 90 midway, floor index, press notes, note detail, manual, daily, settings.
- Shared quality gate at M1: 0 FAIL, 1 expected WARN for missing store frames. After M2 frames were added the gate reports `SUMMARY fails=0 warns=0`: Q2 tap targets PASS (23 buttons, min 44 height); Q3 contrast PASS; Q1 first frame PASS; Q4 uniqueness PASS (14 store frames, 14/14 in each capture tier, 12/12 web shots); Q5 guidance PASS; Q6 rescue tools PASS; Q8 hooks PASS; Q9 store frame order PASS (8 iPhone, 6 iPad); Q10 cleanliness PASS.

### 5.5 M2 release materials completed

- Store frames: 8 iPhone 6.9-inch PNG at 1320x2868 and 6 iPad 13-inch PNG at 2064x2752, composed from the real tall and wide captures with deep navy backgrounds and amber accents. Frame 1 on iPhone is floor 8 real gameplay with live tap count and wall numbers. All 14 frames and their scaled contact sheets were inspected by eye.
- Web gallery: 12 JPEG shots at 360x640 exported from the standard captures; web/icon.png is byte-identical to assets/icon.png; Lato and Share Tech Mono fonts are copied into web/fonts for offline pages.
- Static pages: index.html, privacy.html and support.html authored in the same navy and amber theme, with all rules, content counts, ratings, daily parity and Press Note unlock facts matching the code and data.
- Facts fixture: tools/make_web_facts.py derives floor 1, 8, 16, 61, 90 and daily 01-06, 02-29, 12-31 facts directly from data/levels.json, including opening conflict and opening hint wording.
- Metadata draft: app name 27 chars, subtitle 21 chars, promotional text 144 chars, keywords 70 chars, full description, privacy posture, Guideline 2.1 review-note draft under 4,000 chars, and local screenshot inventory.
- Export and CI: export_presets.cfg points at com.lixing.compileerrorsdarkcorner with iOS 16.0 minimum and project-only export; .github/workflows/ci.yml covers headless rules, UI smoke, three capture tiers, asset composition and Pages validation.
- Validation: tools/check_pages.py reports `PAGES PASS` for 3 pages, 12 gallery shots, ASCII guard, icon, 14 store frames, 42 captures, export preset and docs.

### 5.6 M3 release execution completed

- GitHub repository lm203688/darkcorner published with all 55 tracked app, web, docs and workflow files; Pages root, privacy and support pages verified HTTP 200.
- Remote CI run 52884709425 succeeded: rules, UI smoke, 42 captures, store frames, web shots, web facts and Pages validation all green; artifact `darkcorner-shots` present.
- Review recording: review-lab x11-demo run 52884803364 succeeded, driver log verified every demo step, final trimmed recording is 100.3 s, 720x1280, 20 fps, 1,229,625 bytes, md5 8fb6778f8581bb8840c35844e1143d7a; contact sheet inspected by eye; attachment state COMPLETE.
- Archive: followdeck-ios `darkcorner-ios-archive.yml` run 52885961574 succeeded on xcode-27; build 1 VALID, minOsVersion 16.0, usesNonExemptEncryption false; bound to version 1.0.
- App Store Connect: App ID 6854453709; metadata, categories, FOUR_PLUS rating, $2.99 price, published Data Not Collected privacy, 174-territory availability excluding CHN and 14/14 COMPLETE screenshots verified.
- Submission e2f3bdf5-5350-48f3-ab31-aa6b7742a30e submitted 2026-12-31T02:36:17.052Z; version and submission state WAITING_FOR_REVIEW. Not yet approved or launched.

## 6. UI, readability and audio

- Palette: BG #0b1322, panel #16263c, panel-high #1e3450, line #365a7c, amber #ffb85c, amber-high #ffe0a3, brass #b9864f, brass-dark #6f4d2f, lit fill #493c2c, open fill #132238, cream paper #f2e7cf, ink #172235, text #f5efe2, muted #cdd6e3, success #7fd6c2.
- Walls are brass blocks with an amber count; blank walls show a subtle diagonal cut mark. Open unlit cells are navy, lit open cells warm brown, and lamps are bright amber circles with a glow. Cells and buttons are at least 44 logical pixels at 360 wide; 7x7 cells are about 44.6 logical pixels on the standard viewport.
- Audio is synthesized at runtime; sound can be switched off in SETTINGS. The prototype uses click, lamp turn, success bell and warning tones.
- Offline, no ads, no accounts, no in-app purchases, no third-party SDK, no analytics.

## 7. Carried gates from Book 13 retrospective

- New puzzle family not used in Books 01-13: Akari, with rejected alternatives documented.
- Independent verification of every campaign and daily floor: verify_levels.py reports 90/90 and 366/366 unique, including no redundant-lamp second answer.
- More than 30,000 rule assertions: 95,936 assertions.
- Every button at least 44 logical pixels and non-overlapping: smoke_ui.gd checks buttons and all cell hit zones on game screens.
- 42 screenshots inspected by eye: all three tiers read, no clipping or overlap.
- Machine-generated web facts and store frames are mandatory before release and are now produced and checked in M2.
- Final ASC review notes are 3,949 ASCII characters with seven Guideline 2.1 answers and section 9 recording coverage; a COMPLETE attachment was verified before submission. The in-review binary and metadata stay frozen while WAITING_FOR_REVIEW.
- Postmortem only with verified facts; launch metrics are hypotheses until App Store Connect reports them.

## 8. Milestones and remaining release gate

1. M1 complete: playable Godot prototype, rules, level data, UI smoke, 42 captures and visual review.
2. M2 complete: store frames (8 iPhone 6.9-inch and 6 iPad 13-inch), web gallery, web facts fixture and pages, export preset, metadata draft and CI.
3. M3 complete: GitHub repository and Pages, remote CI, review recording COMPLETE, Xcode 27 archive and Build 1 VALID, App Store Connect setup, readiness assertions and 1.0 submitted WAITING_FOR_REVIEW.
4. Release pending: read-only monitoring until Apple returns a verdict. On READY_FOR_SALE share the App Store link, perform the Windows local backup, write the postmortem and calibrate it with real App Store data. On rejection read the reason read-only and prepare a corrected version.

## 9. Release record

- PASS M1: local Godot 4.8 project boots headless without script errors.
- PASS M1: rule test 95,936 assertions, 0 failures.
- PASS M1: UI smoke 8,846 assertions, 0 failures, including all 90 campaign floors pointer-solved.
- PASS M1: independent Python verifier confirms 90 campaign + 366 daily unique solutions.
- PASS M1: 42 captures rendered and visually inspected.
- PASS M2: 14 store frames at exact App Store dimensions, visually inspected and hash-unique.
- PASS M2: 3 pages, 12 web shots, web icon, web facts, metadata draft, export preset and CI workflow pass check_pages.py and the shared quality gate with 0 FAIL and 0 WARN.
- PASS M3: GitHub/Pages live, remote CI success with artifact, 14/14 store screenshots COMPLETE, review recording COMPLETE and notes 3,949 chars, Xcode 27 archive success, Build 1 VALID and bound, availability 174/175 excluding CHN, submission e2f3bdf5-5350-48f3-ab31-aa6b7742a30e WAITING_FOR_REVIEW since 2026-12-31T02:36:17.052Z.
- PENDING RELEASE: Apple verdict, launch notice and Windows local backup, then postmortem with real ASC data.

## 10. Retrospective and Book 15 acceptance gates

Status: pre-launch retrospective based only on verified production facts. All market, conversion and retention statements are hypotheses until App Store Connect reports real launch data.

### 10.1 Verified facts

- Rules passed 95,936 assertions with 0 failures; UI smoke passed 8,846 assertions with 0 failures, including pointer solves of all 90 campaign floors at par.
- Independent verifier confirmed 90/90 campaign floors and 366/366 daily floors unique.
- Shared quality gate reported fails=0 warns=0 across Q1-Q10; 14 store frames and 42 captures were inspected by eye; page checks passed.
- GitHub remote CI run 52884709425 succeeded after the icon generator was moved into `app/tools/make_icon.py`; artifact `darkcorner-shots` was present and valid.
- Review recording run 52884803364 succeeded; the final attached clip is 100.3 s, 720x1280, 20 fps, 1,229,625 bytes, md5 8fb6778f8581bb8840c35844e1143d7a, attachment COMPLETE.
- Final review notes are 3,949 ASCII characters, demoAccountRequired false, 14/14 screenshots COMPLETE, privacy Data Not Collected published, 174/175 territories on with only CHN off, and version 1.0 plus submission e2f3bdf5-5350-48f3-ab31-aa6b7742a30e are WAITING_FOR_REVIEW since 2026-12-31T02:36:17.052Z.

### 10.2 What worked

- Single-source level data plus independent Python verifier made uniqueness and daily parity auditable before any UI work.
- Deterministic 360x640, 360x780 and 480x640 captures let store frames, web shots and contact sheets share one truth; first iPhone frame showed real floor 8 gameplay with live HUD.
- The review-lab driver exercised wall refusal, lamp toggle, undo refund, restart, hint, par solves on floors 1/2/8, floor index, notes, manual, daily and settings in one take and logged every assertion.
- Pre-submit assertions re-read server state instead of trusting write responses; this caught no false positives and produced an exact record of what Apple received.
- The local ASCII checker covered docs as well as pages; it caught a non-ASCII Windows path added during documentation sync before it was pushed.

### 10.3 Friction and fixes to carry forward

- CI failed on commit 1 because the workflow invoked `tools/make_icon.py` while the icon generator lived outside `app/`. Fix: ship every generator invoked by CI inside `app/tools/` and run the CI script list locally before the first push.
- The submission script failed once decoding a base64 territory ID without padding. Fix: shared helper must add URL-safe padding before `urlsafe_b64decode`; test scripts against a fresh live ID response before the write phase.
- ffmpeg 9 rejected `-vsync`; use the `fps` filter, verify blackdetect bounds and hash the encoded output.
- `xcode-27` runner queued about five minutes and earlier books saw 15-25 minute queues. Fix: allow at least 20 minutes, do not edit YAML or dispatch duplicates while a run is queued.
- Review notes sit near the 4,000-character cap (3,949). Fix: generate the notes with a programmed character budget, append the recording paragraph before attachment write, and assert no pending placeholder and <=4000 characters.
- Build-bound `whatsNew` cannot be edited on first version 1.0; omit it from the metadata payload and verify by readback.
- ASC web-only steps remain: create App record, publish privacy questionnaire, set availability, invite the account holder to the internal group. API cannot replace them.

### 10.4 Hypotheses to calibrate only with real launch data

- $2.99 premium Akari positioning will attract enough puzzle players without a free trial; verify via App Store Connect product page views, downloads and proceeds.
- The floor-based 6-chapter campaign and press-note unlocks will drive retention; verify via sessions, daily play and crashes once Apple exposes real metrics.
- The calm navy/amber visual system and first-frame live gameplay will convert page views; verify via product page conversion, not assumption.
- None of the above is claimed as proven before launch.

### 10.5 Book 15 M0-M3 acceptance gates

1. M0: pick a puzzle family not used in Books 01-14, document rejected alternatives and a fresh fictional setting; write the GDD and this retrospective readback before coding.
2. M1: at least 30,000 rule assertions and 0 failures; independent verifier checks every campaign puzzle and all 366 daily dates; any in-house solver uniqueness metric must be cross-checked against brute force.
3. M1 UI: every button is at least 44 logical pixels inside viewport and pairwise non-overlapping; full pointer playthrough solves every campaign floor at par with 0 failures.
4. M2 visuals: 14 unique deterministic captures at each of three tiers, all visually inspected; 14 store frames at exact App Store dimensions (8 iPhone 6.9-inch, 6 iPad 13-inch), hash-unique, first frame live gameplay.
5. M2 web/docs: index, privacy and support pages plus 12 gallery shots; web facts generated from source data; shared quality gate fails=0 warns=0; check_pages PASS including ASCII guard on pages, docs and scripts.
6. M3 repository: repository contains every tool CI invokes from commit 1; remote CI success and artifact verified; root/privacy/support all HTTP 200.
7. M3 recording: scripted review-lab run succeeds; blackdetect trim, 720x1280 or accepted App Review dimensions, md5 recorded, 20-frame contact sheet inspected; attachment COMPLETE; final review notes 3,500-3,999 ASCII characters, no pending text.
8. M3 archive: workflow pins xcode-27 with an Xcode>=27/iOS 27 SDK guard, Godot 4.8, archive-export-verify-upload steps; Build VALID with minOs 16.0 and usesNonExemptEncryption false; allow queue wait without changing YAML.
9. M3 ASC: readback verifies 14/14 screenshots COMPLETE, price schedule, published Data Not Collected, 174/175 territories with only CHN off, rights and copyright, review notes and demoAccountRequired false; bind build, create submission, PATCH submitted and read back both version and submission WAITING_FOR_REVIEW; then freeze.
10. Release aftermath: on READY_FOR_SALE share link and perform Windows local backup of source, 42 captures, 14 store frames, metadata, pages and release files as zip plus extracted tree, excluding .git, .godot, build caches and all secrets; update backup manifest and checksum JSON; calibrate this retrospective only with real ASC data.
