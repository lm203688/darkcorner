# Compile Errors: Dark Corner

Book 14 of Compile Errors: Volume II. A calm light-up floor puzzle (Akari) for iPhone and iPad, built with Godot 4.8. Current stage: M3 complete, version 1.0 submitted for App Review and waiting (submitted 2026-12-31).

## What it is

Each floor is an N by N grid of open squares and numbered cut walls, N from 5 to 7. A wall number says exactly how many lamps touch that wall. Tap an open square to toggle a lamp. Lamps never share an edge. Every lamp lights its row and column until a wall stops the ray. Every open square must be lit and every wall must have its exact count.

- 90 campaign floors across six chapters of 15, from 5 x 5 margins to 7 x 7 night galleries.
- 366 seeded daily floors, one per calendar date including 29 February, alternating 6 x 6 and 7 x 7.
- 8 Press Notes opened by lighting floors 1, 16, 31, 46, 61, 76, 79 and 90.
- Par is the number of lamps in the unique solution, so par is also the minimum taps.
- Budget is par plus eight. UNDO refunds one tap; RESTART returns the opening floor.
- At par is CLEAN LIGHT, within four extra taps is WORKING LIGHT, otherwise HEAVY LIGHT.
- HINT names the first square whose lamp state differs from the answer and whether to add or remove it; it costs no tap.
- Offline, English only, no ads, no accounts, no in-app purchases.

## Project layout

- `scripts/engine.gd` - pure rules: walls, lamp toggle, lighting, pass check, first conflict, hint and rating.
- `scripts/main.gd` - custom-drawn Godot UI, save file, audio synthesis and navigation.
- `scripts/capture_shots.gd` - deterministic pointer-driven screenshot capture.
- `data/levels.json` - 90 campaign floors, 366 daily floors, 8 notes, 6 chapters.
- `tests/test_rules.gd` - 95,936 rule assertions over all 456 floors.
- `tests/smoke_ui.gd` - 8,846 pointer and layout checks including all 90 campaign floors.
- `tools/gen_levels.py` - deterministic generator with strict unique-answer gate.
- `tools/verify_levels.py` - independent solver and checker that does not import the generator.
- `tools/make_icon.py` - 1024 x 1024 opaque icon renderer.
- `shots/`, `shots_tall/`, `shots_wide/` - 14 captures each at 360x640, 360x780 and 480x640.
- `store/` - 8 iPhone 6.9-inch frames (1320x2868) and 6 iPad 13-inch frames (2064x2752).
- `web/` - fonts, web icon and 12 gallery JPEGs; pages live in the project root.
- `index.html`, `privacy.html`, `support.html` - static release pages in the navy and amber theme.
- `docs/GDD.md` - rules, content, M1 and M2 verification evidence, palette and remaining release gates.
- `docs/APP_STORE_METADATA_DRAFT.md` - planned metadata, privacy posture and Guideline 2.1 notes.
- `docs/web_facts.json` - facts generated from `data/levels.json`.
- `export_presets.cfg` - planned iOS preset for `com.lixing.compileerrorsdarkcorner`; CI is `.github/workflows/ci.yml`.
- `tools/make_store_shots.py`, `tools/make_web_shots.py`, `tools/make_contact_sheet.py`, `tools/make_web_facts.py`, `tools/check_pages.py` - release asset builders and validator.
- `docs/contact_sheet.png`, `docs/contact_tall.png`, `docs/contact_wide.png`, `docs/contact_store_iphone.png`, `docs/contact_store_ipad.png` - inspected contact sheets.

## Reproduce

```powershell
python tools/gen_levels.py
python tools/verify_levels.py
python tools/make_icon.py
python tools/make_web_facts.py
python tools/check_pages.py
```

Godot checks (set `GODOT` to the local Godot 4.8 console executable):

```powershell
godot --headless --path . --script tests/test_rules.gd
godot --headless --path . --script tests/smoke_ui.gd
```

Screenshot capture uses `XZ_SHOT_DIR` and `XZ_SHOT_TAG`, at 360x640, 360x780 and 480x640:

```powershell
$env:XZ_SHOT_DIR='shots'; $env:XZ_SHOT_TAG='std'
godot --path . --resolution 360x640 --script scripts/capture_shots.gd
```

## Shipping identity

- App Store name: Compile Errors: Dark Corner
- App Apple ID: 6854453709
- Bundle ID: com.lixing.compileerrorsdarkcorner
- SKU: darkcorner-ios-001
- Price: USD 2.99
- Primary category: Games / Puzzle (secondary Games / Board)
- Save file: user://dark_corner_save.json
- Supply: 174 territories, excluding China mainland
- App Store link: https://apps.apple.com/app/id6854453709 (share only after approval)
- Release state: WAITING_FOR_REVIEW since 2026-12-31T02:36:17.052Z; not yet approved or launched.
