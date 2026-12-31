# Release Status - Compile Errors: Dark Corner

## Current state

- Book 14 of Compile Errors: Volume II.
- Version: 1.0.
- Bundle ID: com.lixing.compileerrorsdarkcorner (planned; not yet registered).
- SKU: darkcorner-ios-001 (planned).
- App Apple ID: not yet created.
- Public App Store link: not yet assigned.
- Stage: M2 release materials complete locally. Not yet pushed to GitHub, not yet archived, not submitted, not approved, not launched.
- Platform target: iPhone and iPad, iOS 16.0+, Godot 4.8, Xcode 27 / iOS 27 SDK archive planned.
- Price planned: USD 2.99 premium; supply planned all territories except mainland China.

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
- GDD, metadata draft, README, CI workflow, export preset and ignore rules written.

## Gate log

1. PASS M1: playable Godot prototype, rule/UI/level verification and 42 captures.
2. PASS M2: store frames, web gallery, index/privacy/support pages, web facts, metadata draft, export preset, CI workflow and local validators.
3. PENDING M3: GitHub repository and Pages; remote CI run and artifact check; Xcode 27 archive and Build 1 upload; App Store Connect app record, metadata, privacy, availability, screenshots and review recording; pre-submit gate; submit 1.0.
4. PENDING release: read-only monitoring until Apple returns a verdict. On READY_FOR_SALE share the assigned App Store link, perform the Windows local backup, and calibrate the postmortem with real App Store data. On rejection read the reason read-only and prepare a corrected version.

## Constraints

- English only across UI, comments, metadata and pages.
- Zero cost, offline, no ads, no in-app purchases, no accounts, no third-party SDK.
- Xcode 27 / iOS 27 SDK for new builds; Godot 4.8; iOS 16.0 deployment target.
- Never edit an in-review binary or metadata while WAITING_FOR_REVIEW.
- Every new build is GAMES category only; do not touch utility or calculator apps.
- No passwords, tokens, cookies, verification codes or private keys in any file, log or report.
