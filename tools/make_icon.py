"""Render the 1024x1024 opaque icon for Compile Errors: Dark Corner."""
from PIL import Image, ImageDraw
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / "assets" / "icon.png"

BG = (11, 19, 34)
BG2 = (21, 38, 60)
LINE = (54, 90, 124)
WALL = (111, 77, 47)
BRASS = (185, 134, 79)
AMBER = (255, 184, 92)
AMBER_HI = (255, 224, 163)
CREAM = (242, 231, 207)
INK = (23, 34, 53)
LIT = (72, 60, 44)


def main():
    s = 1024
    img = Image.new("RGB", (s, s), BG)
    d = ImageDraw.Draw(img)
    # subtle blueprint rings
    for r in range(760, 180, -80):
        col = tuple(min(255, c + (6 if r < 400 else 3)) for c in BG2)
        d.ellipse((512 - r, 512 - r, 512 + r, 512 + r), outline=col, width=8)
    # frame
    m = 128
    d.rounded_rectangle((m, m, s - m, s - m), radius=58, fill=BG2, outline=BRASS, width=14)
    m2 = m + 36
    d.rounded_rectangle((m2, m2, s - m2, s - m2), radius=36, fill=INK, outline=LINE, width=8)
    # 4 x 4 floor
    gx, gy, cell, gap = 248, 248, 128, 16
    walls = {(0, 3): 1, (1, 0): 2, (2, 2): 0, (3, 1): 1, (3, 3): 0}
    lamps = {(0, 0), (1, 2), (2, 1), (3, 3) if False else (3, 0)}
    # lit cells for the icon graphic (warm tiles, no strict puzzle claim)
    lit = {(0, 0), (0, 1), (0, 2), (1, 2), (1, 1), (1, 3), (2, 1), (2, 0), (3, 0), (2, 3), (3, 2), (3, 3), (0, 3), (2, 2), (3, 1)}
    for r in range(4):
        for c in range(4):
            x = gx + c * (cell + gap)
            y = gy + r * (cell + gap)
            if (r, c) in walls:
                d.rounded_rectangle((x, y, x + cell, y + cell), radius=14, fill=WALL, outline=BRASS, width=7)
                clue = walls[(r, c)]
                if clue:
                    cx, cy = x + cell // 2, y + cell // 2
                    if clue == 1:
                        d.line((cx, cy - 28, cx, cy + 28), fill=AMBER_HI, width=14)
                        d.line((cx - 22, cy - 6, cx, cy - 26), fill=AMBER_HI, width=12)
                        d.line((cx + 22, cy - 6, cx, cy - 26), fill=AMBER_HI, width=12)
                    else:
                        d.line((cx - 18, cy - 12, cx, cy + 22), fill=AMBER_HI, width=14)
                        d.line((cx, cy + 22, cx + 18, cy - 12), fill=AMBER_HI, width=14)
                else:
                    d.ellipse((x + 46, y + 46, x + 82, y + 82), fill=(70, 103, 135))
            else:
                fill = LIT if (r, c) in lit else (19, 34, 56)
                border = (150, 118, 80) if (r, c) in lit else LINE
                d.rounded_rectangle((x, y, x + cell, y + cell), radius=14, fill=fill, outline=border, width=6)
                if (r, c) in lamps:
                    cx, cy = x + cell // 2, y + cell // 2
                    for rr, col in ((58, (92, 66, 38)), (44, (150, 102, 50)), (31, AMBER), (18, AMBER_HI)):
                        d.ellipse((cx - rr, cy - rr, cx + rr, cy + rr), fill=col)
    # small label bars at bottom
    d.rounded_rectangle((248, 790, 776, 812), radius=10, fill=BRASS)
    d.rounded_rectangle((330, 834, 694, 846), radius=6, fill=LINE)
    img.save(OUT, "PNG", optimize=True)
    print("WROTE", OUT, OUT.stat().st_size)


if __name__ == "__main__":
    main()
