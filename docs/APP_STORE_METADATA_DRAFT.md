# App Store Metadata Draft - Compile Errors: Dark Corner

## Identity

- Book 14 of Compile Errors: Volume II
- App name (27 chars): Compile Errors: Dark Corner
- Subtitle: Light-Up Logic Puzzle
- App Apple ID: 6854453709
- Public App Store link: https://apps.apple.com/app/id6854453709 (share only after approval)
- Bundle ID: com.lixing.compileerrorsdarkcorner
- SKU: darkcorner-ios-001
- Version: 1.0
- Primary category: Games / Puzzle
- Secondary category: Games / Board
- Age rating: 4+
- Planned price: USD 2.99
- Supply: all territories except China mainland
- Copyright: 2026 Xing Li

## Promotional text (planned, 170 chars max)

Set a lamp. Every wall needs its count, lamps never touch and no square stays dark. 90 night floors plus a fresh daily light-up puzzle, offline.

## Description

Set a lamp. Light the floor.

Dark Corner is a calm, premium light-up logic puzzle (Akari) set on a night floor after hours. Every wall number states exactly how many lamps touch it. Lamps never share an edge. A lamp lights its own square and every open square along its row and column until a wall stops the ray. Tap any open square to set or lift a lamp. The floor is lit as soon as every wall has its exact count, no two lamps touch and every open square is lit.

No guessing and no timer. Each floor was grown from a valid covering lamp plan, pruned so no lamp was redundant, and accepted only when a solver confirmed exactly one answer. The solver checks every remaining unknown square, so an extra non-touching lamp counts as a second answer and is rejected. An independent solver then re-checked all 90 campaign floors and all 366 daily floors. The message line names the first fault in words, so careful reading beats trial and error.

- 90 campaign floors across six chapters, from five-by-five margins to seven-by-seven night galleries.
- 366 daily floors, one seeded floor for every calendar date of the leap-year cycle, including 29 February. No streaks and no timer.
- Eight Press Notes filed by lighting chapter openers and two late floors.
- Light a floor at par for CLEAN LIGHT, within four extra taps for WORKING LIGHT, or inside the budget for HEAVY LIGHT.
- Unlimited UNDO and RESTART, plus a HINT that names the first open square whose lamp state differs from the answer and whether to add or remove a lamp, without moving it for you.
- One local save file. No account, no analytics, no network, no ads and no in-app purchases.

Warm amber lamps, brass cut walls, deep navy floor plans and synthesized night-floor tones: a quiet puzzle for a coffee break or a long evening.

## Keywords (planned, 100 chars max)

puzzle,logic,akari,light,up,lamp,grid,brain,offline,daily,calm,premium

## URLs (published on GitHub Pages, all HTTP 200)

- Support URL: https://lm203688.github.io/darkcorner/support.html
- Privacy Policy URL: https://lm203688.github.io/darkcorner/privacy.html
- Marketing URL: https://lm203688.github.io/darkcorner/

## What's New in 1.0

Initial release.

## App Privacy

Data Not Collected. No tracking, no third-party SDKs, no account. Local save only.

## Review notes draft (Guideline 2.1 hardening; to be finalized with the built review record)

PURPOSE AND PLAY: Dark Corner is a solo, fully offline light-up logic puzzle (Akari) for general audiences. Each floor is an N by N grid, N from 5 to 7. Each brass wall carries a count from 0 to 4: exactly that many lamps must sit in the open squares sharing an edge with the wall. A blank wall is zero. A lamp lights its own open square and every open square in its row and column until a wall stops the ray. Two lamps may never share an edge; diagonal neighbours are allowed. The floor is lit when every wall has its exact count, no lamps touch and every open square is lit. Tap an open square to toggle one lamp. Tap a wall and the game refuses, costs no tap and replies WALLS ARE FIXED. READ THE COUNT.

FIRST THREE ACTIONS: On first launch an automatic coach card shows a 3x3 example with three amber lamps and two brass walls, plus the line SET A LAMP. LIGHT THE FLOOR. Tap OPEN THE FIRST FLOOR to open floor 1 (5x5, The Margin Lamp, par 6, budget 14). The opening floor is empty and its unique answer needs six lamps; it reads WALL ROW 2 COL 2: 0 LAMPS, NEEDS 2. Tap row 1 col 1 to set a lamp: taps read 01 / 14 and the message names the first fault. Tap HINT: the message reads ROW 1 COL 1: ADD A LAMP. at opening and the square is outlined without moving.

COMPLETION CONDITION: A floor is lit when every wall has its exact count, no two lamps share an edge and every open square is lit. The overlay shows FLOOR LIT with CLEAN LIGHT (at par), WORKING LIGHT (within four extra taps) or HEAVY LIGHT (inside the budget), then NEXT, AGAIN and INDEX. Par is the number of lamps in the stored answer because the opening floor is empty; floor 1 par is 6 and budget is 14. Each open-square tap costs one. UNDO lifts the last lamp tap and refunds one tap. RESTART returns the opening floor at zero taps. If taps reach the budget first, the card reads TAPS SPENT with UNDO and RESTART always available. FLOOR INDEX lists six chapters and 90 floors. PRESS NOTES lists eight notes. HOW TO PLAY explains five rules. SETTINGS toggles sound and offers a two-tap erase. DAILY FLOOR opens today's seeded floor. All content is included.

NO ACCOUNT: No login, sign-up, email, purchase, subscription or age gate. Every floor, daily floor, note and tone is on the device.

OFFLINE AND PRIVATE: No network requests, no ads, no analytics, no third-party SDK, no data collection. Progress is one local JSON file; erasing it in SETTINGS needs a second confirming tap.

SUPPLY: Available in all App Store territories except China mainland.

RESET: SETTINGS has ERASE PROGRESS. First tap arms confirmation, second clears the local save and returns to title. Deleting and reinstalling also resets progress.

ACCESSIBILITY: All controls and tappable squares are at least 44 logical pixels. Text contrast meets targets. State uses text, shape and position as well as colour: lamps are bright circles with a glow; lit squares are warm brown with a lighter border; walls are raised brass blocks with a printed count; blank walls carry a diagonal cut mark; faults are written in the message line; the hinted square has an amber outline. Layout reflows for standard and tall phones and tablets.

Review recording (attached and COMPLETE in App Store Connect): "darkcorner-1.0-review-recording.mp4", 9:16, 720x1280, 100.3 s, silent capture of the real desktop app. Coverage includes the first-run coach card, OPEN THE FIRST FLOOR, setting and lifting a lamp, wall refusal, TAPS SPENT, UNDO and RESTART, HINT, clean solves at par on floors 1, 2 and 8, FLOOR INDEX, PRESS NOTES and note detail, HOW TO PLAY, DAILY FLOOR for 31 Dec 2026 and SETTINGS. The final ASC review notes are 3,949 ASCII characters with section 9 completed and no pending placeholder.

## Screenshots (uploaded to App Store Connect)

- iPhone 6.9": store/iphone-01.png through store/iphone-08.png (1320x2868). Frame 1 is floor 8 midway with the live tap count and wall numbers.
- iPad 13": store/ipad-01.png through store/ipad-06.png (2064x2752). Frame 1 is floor 16 midway on a five-by-five floor.
- Delivery: 14/14 screenshots are COMPLETE in App Store Connect (`APP_IPHONE_67` and `APP_IPAD_PRO_3GEN_129` sets).

## Build and submission record

- Local project: Godot 4.8, iOS 16.0 minimum, portrait only.
- Export preset: export_presets.cfg with bundle com.lixing.compileerrorsdarkcorner and team 98KA35Y747.
- Repository and Pages: https://github.com/lm203688/darkcorner and https://lm203688.github.io/darkcorner/; remote CI `darkcorner-ci` run 52884709425 succeeded with artifact `darkcorner-shots`.
- Archive: followdeck-ios workflow `darkcorner-ios-archive.yml`, run 52885961574 succeeded on xcode-27 (Xcode 27 / iOS 27 SDK, Godot 4.8), signed archive exported and uploaded.
- Build 1: Apple build ID 5b272b7e-3161-4ef2-8a77-fd68135b8571, state VALID, minOsVersion 16.0, usesNonExemptEncryption false; bound to version 1.0.
- App Store Connect: version ID d172b6a0-a239-4757-8076-2c3914848509; price $2.99; GAMES / GAMES_PUZZLE / GAMES_BOARD; FOUR_PLUS; privacy Data Not Collected published; supply 175 territories total, 174 on, only CHN off.
- Submission: ID e2f3bdf5-5350-48f3-ab31-aa6b7742a30e, state WAITING_FOR_REVIEW, submittedDate 2026-12-31T02:36:17.052Z.
- No approval or launch is claimed yet.
