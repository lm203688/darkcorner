#!/usr/bin/env python3
"""Build docs/web_facts.json from data/levels.json using the exact rules wording."""
import json
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "data", "levels.json")
OUT = os.path.join(ROOT, "docs", "web_facts.json")


def is_wall(lv, i):
    return lv["walls"][i] >= 0


def adjacent(lv, cells, idx):
    n = lv["n"]
    r, c = divmod(idx, n)
    total = 0
    for dr, dc in ((-1, 0), (1, 0), (0, -1), (0, 1)):
        rr, cc = r + dr, c + dc
        if 0 <= rr < n and 0 <= cc < n:
            j = rr * n + cc
            if not is_wall(lv, j) and cells[j] == 1:
                total += 1
    return total


def lit(lv, cells, idx):
    n = lv["n"]
    if is_wall(lv, idx):
        return True
    r, c = divmod(idx, n)
    if cells[idx] == 1:
        return True
    for dr, dc in ((-1, 0), (1, 0), (0, -1), (0, 1)):
        rr, cc = r + dr, c + dc
        while 0 <= rr < n and 0 <= cc < n:
            j = rr * n + cc
            if is_wall(lv, j):
                break
            if cells[j] == 1:
                return True
            rr += dr
            cc += dc
    return False


def first_conflict(lv, cells):
    n = lv["n"]
    for r in range(n):
        for c in range(n):
            i = r * n + c
            if is_wall(lv, i):
                continue
            if cells[i] != 1:
                continue
            if r + 1 < n and not is_wall(lv, (r + 1) * n + c) and cells[(r + 1) * n + c] == 1:
                return "TWO LAMPS TOUCH AT ROW %d COL %d." % (r + 1, c + 1)
            if c + 1 < n and not is_wall(lv, r * n + c + 1) and cells[r * n + c + 1] == 1:
                return "TWO LAMPS TOUCH AT ROW %d COL %d." % (r + 1, c + 1)
    for i in range(n * n):
        if is_wall(lv, i):
            got = adjacent(lv, cells, i)
            want = lv["walls"][i]
            if got != want:
                return "WALL ROW %d COL %d: %d LAMPS, NEEDS %d." % (i // n + 1, i % n + 1, got, want)
    for i in range(n * n):
        if not is_wall(lv, i) and not lit(lv, cells, i):
            return "ROW %d COL %d IS STILL DARK." % (i // n + 1, i % n + 1)
    return "NO CONFLICT YET."


def hint_at_open(lv):
    n = lv["n"]
    for i in range(n * n):
        if is_wall(lv, i):
            continue
        if lv["solution"][i] != 0:
            action = "ADD A LAMP" if lv["solution"][i] == 1 else "REMOVE THIS LAMP"
            return "ROW %d COL %d: %s." % (i // n + 1, i % n + 1, action)
    return ""


def first_wall_clue(lv):
    for i, w in enumerate(lv["walls"]):
        if w > 0:
            return [i // lv["n"] + 1, i % lv["n"] + 1], w
    return None, None


def form_fact(lv):
    n = lv["n"]
    opening = [0] * (n * n)
    wall, clue = first_wall_clue(lv)
    return {
        "n": n,
        "name": lv.get("name", ""),
        "par": lv["par"],
        "budget": lv["budget"],
        "opening_conflict": first_conflict(lv, opening),
        "hint_message": hint_at_open(lv),
        "first_numbered_wall": {"row": wall[0], "col": wall[1], "clue": clue} if wall else None,
        "lamp_count": sum(1 for v in lv["solution"] if v == 1),
    }


def main():
    d = json.load(open(DATA, encoding="utf-8"))
    levels = d["levels"]
    daily = {x["key"]: x for x in d["daily"]}
    facts = {
        "title": d["title"],
        "book": d["book"],
        "campaign_count": len(levels),
        "chapter_count": len(d["chapters"]),
        "leap_days": 366,
        "note_count": len(d["notes"]),
        "chapters": d["chapters"],
        "notes": [{"id": n["id"], "title": n["title"], "unlock_floor": levels[n["unlock_page"]]["id"]} for n in d["notes"]],
        "form1": form_fact(levels[0]),
        "form8": form_fact(levels[7]),
        "form16": form_fact(levels[15]),
        "form61": form_fact(levels[60]),
        "form90": form_fact(levels[89]),
        "daily1229": form_fact(next(x for x in d["daily"] if x["key"] == "02-29")),
        "daily0106": form_fact(daily["01-06"]),
        "daily1231": form_fact(daily["12-31"]),
    }
    facts["daily1229"]["key"] = "02-29"
    facts["daily0106"]["key"] = "01-06"
    facts["daily1231"]["key"] = "12-31"
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="ascii") as fh:
        json.dump(facts, fh, indent=2, sort_keys=True)
        fh.write("\n")
    print("wrote", OUT)
    print(json.dumps({k: facts[k] for k in ("form1", "form8", "form16", "form61", "form90", "daily0106", "daily1231")}, indent=2))


if __name__ == "__main__":
    main()
