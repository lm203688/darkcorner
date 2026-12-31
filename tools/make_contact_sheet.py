#!/usr/bin/env python3
"""Build docs/contact_sheet.png from the 14 captures at 360x640."""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FONT_DIR = os.path.join(ROOT, "assets", "fonts")
F_BOLD = os.path.join(FONT_DIR, "Lato-Bold.ttf")
F_REG = os.path.join(FONT_DIR, "Lato-Regular.ttf")

BG = (11, 19, 34)
TEXT = (245, 239, 226)
AMBER = (255, 184, 92)
MUTED = (205, 214, 227)

SHOTS = [
    ("01_title.png", "01 / TITLE"),
    ("02_coach.png", "02 / FIRST-RUN COACH"),
    ("03_floor_01_fresh.png", "03 / FLOOR 1 FRESH"),
    ("04_floor_08_mid.png", "04 / FLOOR 8 MIDWAY"),
    ("05_floor_08_solved.png", "05 / CLEAN LIGHT"),
    ("06_floor_16_chapter2.png", "06 / CHAPTER II: FLOOR 16"),
    ("07_floor_61_chapter5.png", "07 / CHAPTER V: FLOOR 61"),
    ("08_floor_90_final.png", "08 / FINAL FLOOR 90"),
    ("09_floor_index.png", "09 / FLOOR INDEX"),
    ("10_notes_p1.png", "10 / PRESS NOTES I"),
    ("11_note_detail.png", "11 / PRESS NOTE FILE"),
    ("12_manual.png", "12 / HOW TO LIGHT"),
    ("13_daily.png", "13 / DAILY FLOOR 31 DEC"),
    ("14_settings.png", "14 / SETTINGS"),
]

COLS = 4
CELL_W, CELL_H = 360, 640
PAD = 26
CAP_H = 54


def main():
    rows = (len(SHOTS) + COLS - 1) // COLS
    head_h = 118
    W = PAD + COLS * (CELL_W + PAD)
    H = head_h + rows * (CELL_H + CAP_H + PAD) + PAD
    sheet = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(sheet)
    fb = ImageFont.truetype(F_BOLD, 34)
    fr = ImageFont.truetype(F_REG, 20)
    title = "COMPILE ERRORS: DARK CORNER  /  CAPTURE SHEET"
    tw = d.textlength(title, font=fb)
    d.text(((W - tw) / 2, 32), title, font=fb, fill=TEXT)
    sub = "14 captures at 360x640  /  Godot 4.8  /  90 floors + 366 daily floors  /  English only"
    sw = d.textlength(sub, font=fr)
    d.text(((W - sw) / 2, 78), sub, font=fr, fill=AMBER)
    for i, (name, cap) in enumerate(SHOTS):
        r, c = divmod(i, COLS)
        x = PAD + c * (CELL_W + PAD)
        y = head_h + r * (CELL_H + CAP_H + PAD)
        im = Image.open(os.path.join(ROOT, "shots", name)).convert("RGB")
        sheet.paste(im, (x, y))
        d.rectangle([x - 1, y - 1, x + CELL_W, y + CELL_H], outline=(54, 90, 124))
        cw = d.textlength(cap, font=fr)
        d.text((x + (CELL_W - cw) / 2, y + CELL_H + 14), cap, font=fr, fill=MUTED)
    out = os.path.join(ROOT, "docs", "contact_sheet.png")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    sheet.save(out)
    print("wrote", out, sheet.size)


if __name__ == "__main__":
    main()
