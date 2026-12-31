# Release Status - Compile Errors: Dark Corner

## Current state

- Book 14 of Compile Errors: Volume II.
- Version: 1.0.
- Bundle ID: com.lixing.compileerrorsdarkcorner (registered, resource AR62Y733H4).
- SKU: darkcorner-ios-001.
- App Apple ID: 6854453709.
- Public App Store link: not yet assigned; use https://apps.apple.com/app/id6854453709 only after approval.
- App Store Connect version ID: d172b6a0-a239-4757-8076-2c3914848509.
- Submission ID: e2f3bdf5-5350-48f3-ab31-aa6b7742a30e.
- State: WAITING_FOR_REVIEW, submitted 2026-12-31T02:36:17.052Z.
- Stage: M3 complete and submitted for App Review. Not yet approved or launched.
- Platform target: iPhone and iPad, iOS 16.0+, Godot 4.8, Xcode 27 / iOS 27 SDK signed archive.
- Price: USD 2.99 premium; supply 174 of 175 territories, excluding mainland China.
- Repository: https://github.com/lm203688/darkcorner
- Pages: https://lm203688.github.io/darkcorner/ (index, privacy.html and support.html all HTTP 200).

## M1 + M2 local verification completed

- Rules: `RULE CHECKS: 95936 assertions, 0 failures` and `RULE TEST PASS`.
- UI smoke: `UI CHECKS: 8846 assertions, 0 failures` and `UI TEST PASS`, including all 90 campaign floors solved by pointer taps at par.
- Independent level verification: `VERIFY OK: campaign 90/90 unique, daily 366/366 unique, notes 8, chapters 6`.
- Captures: 14 standard (360x640), 14 tall (360x780) and 14 wide (480x640), all inspected by eye.
- Store frames: 8 iPhone 6.9-inch (1320x2868) and 6 iPad 13-inch (2064x2752), all inspected by eye; first iPhone frame is floor 8 real gameplay.
- Web gallery: 12 JPEG shots at 360x640 plus full-size web icon identical to assets/icon.png.
- Shared Godot quality gate: `SUMMARY fails=0 warns=0`; all nine checks PASS including store frames.
- Pages bundle checker: `PAGES PASS` for 3 pages, 12 gallery shots, ASCII guard, icon, 14 store frames, 42 captures, export preset and docs.
- Facts source: tools/make_web_facts.py derives floor 1, 8, 16, 61, 90 and daily facts directly from data/levels.json.

## M3 release execution

- GitHub: created lm203688/darkcorner; pushed 55 files after adding project-local tools/make_icon.py required by CI. Remote `darkcorner-ci` run 52884709425 succeeded; artifact `darkcorner-shots` 7,140,161 bytes present.
- Pages: enabled from main root; root, privacy and support pages verified HTTP 200.
- App Store Connect: app record created in the ASC web UI; bundle registered through the API.
- Metadata: subtitle `Light-Up Logic Puzzle`; promo 144 chars; keywords 70 chars; description 1,793 chars; review notes 3,949 chars with `9. Review recording` and `demoAccountRequired=false`.
- Categorization and rating: GAMES / GAMES_PUZZLE / GAMES_BOARD; FOUR_PLUS; all age-rating responses default NONE/false.
- Rights and copyright: `DOES_NOT_USE_THIRD_PARTY_CONTENT`; `2026 Xing Li`.
- Price: $2.99 price point `eyJzIjoiNjg1NDQ1MzcwOSIsInQiOiJVU0EiLCJwIjoiMTAwMzYifQ`; appPriceSchedule created 201.
- Privacy: Data Not Collected questionnaire published in ASC web, page shows published by Xing Li and product preview "Data Not Collected".
- Availability: 175 territories total, 174 available, only CHN unavailable (`available=false`).
- Screenshots: 8 iPhone 6.9-inch (`APP_IPHONE_67`) and 6 iPad 13-inch (`APP_IPAD_PRO_3GEN_129`), 14/14 asset delivery state COMPLETE.
- Review recording: review-lab x11-demo run 52884803364 succeeded. Driver log confirmed coach, floor 1 wall refusal, lamp on, TAPS SPENT at 14/14, UNDO/RESTART, HINT, CLEAN LIGHT 6 taps, floor 2 clean, floor 8 hint and clean 7 taps, FLOOR INDEX, PRESS NOTES/detail, HOW TO PLAY, daily 2026-12-31 clean 11 taps, SETTINGS. Trimmed to 100.3 s, 720x1280, 20 fps, 1,229,625 bytes, md5 `8fb6778f8581bb8840c35844e1143d7a`; contact sheet inspected by eye. Attached as `darkcorner-1.0-review-recording.mp4`, attachment ID 2176eb57-25f3-4ba4-985a-0038fed48c3e, state COMPLETE.
- Archive workflow: lm203688/followdeck-ios `.github/workflows/darkcorner-ios-archive.yml` commit c5d858249b88ea18039ac2d9fe4e97e7d7d3cf95; run 52885961574 succeeded on xcode-27 (selected Xcode 27 / iOS 27 SDK, Godot 4.8), signing, archive, export, verify and altool upload all green.
- Build: ID 5b272b7e-3161-4ef2-8a77-fd68135b8571, version 1, processingState VALID, minOsVersion 16.0, usesNonExemptEncryption false. Bound to version 1.0 and added to internal TestFlight group.
- TestFlight: internal group `Internal` ID d70709fd-f072-49fe-837c-fd0616534ffa; account holder invited (state INVITED) and build 1 attached.

## Gate log

1. PASS M1: playable Godot prototype, rule/UI/level verification and 42 captures.
2. PASS M2: store frames, web gallery, index/privacy/support pages, web facts, metadata draft, export preset, CI workflow and local validators.
3. PASS M3: GitHub repository and Pages; remote CI run and artifact; review recording attached COMPLETE with notes updated; Xcode 27 archive and Build 1 VALID; ASC app record, metadata, price, age rating, privacy, availability and 14 screenshots COMPLETE; pre-submit assertions passed; 1.0 submitted WAITING_FOR_REVIEW.
4. PENDING release: read-only monitoring until Apple returns a verdict. On READY_FOR_SALE share https://apps.apple.com/app/id6854453709, perform the Windows local backup to the DarkCorner folder under the existing iOS game backup root on the Desktop, and calibrate the postmortem with real App Store data. On rejection read the reason read-only and prepare a corrected version.

## Constraints

- English only across UI, comments, metadata and pages.
- Zero cost, offline, no ads, no in-app purchases, no accounts, no third-party SDK.
- Xcode 27 / iOS 27 SDK for new builds; Godot 4.8; iOS 16.0 deployment target.
- Never edit an in-review binary or metadata while WAITING_FOR_REVIEW.
- Every new build is GAMES category only; do not touch utility or calculator apps.
- No passwords, tokens, cookies, verification codes or private keys in any file, log or report.
