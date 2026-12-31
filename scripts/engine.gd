extends RefCounted
## Pure rules for Compile Errors: Dark Corner.
## Each proof is an n x n light-up floor. A wall cell stores its exact lamp
## count 0..4 (0 is a blank cut wall); -1 marks an open floor cell. Tapping an
## open cell toggles one lamp. A form is passed when every wall has its exact
## count, no two lamps share an edge, and every open cell is lit.

const RATING_CLEAN := "CLEAN LIGHT"
const RATING_STEADY := "WORKING LIGHT"
const RATING_LATE := "HEAVY LIGHT"


static func grid_size(level: Dictionary) -> int:
	return int(level.get("n", 0))


static func cell_count(level: Dictionary) -> int:
	var n := grid_size(level)
	return n * n


static func wall_at(level: Dictionary, idx: int) -> int:
	var walls: Array = level.get("walls", [])
	if idx < 0 or idx >= walls.size():
		return -2
	return int(walls[idx])


static func is_wall(level: Dictionary, idx: int) -> bool:
	return wall_at(level, idx) >= 0


static func wall_clue(level: Dictionary, idx: int) -> int:
	var w := wall_at(level, idx)
	return w if w >= 0 else 0


static func start_values(level: Dictionary) -> Array:
	var out: Array = []
	for i in range(cell_count(level)):
		out.append(0)
	return out


static func solution_values(level: Dictionary) -> Array:
	var out: Array = []
	for v in level.get("solution", []):
		out.append(int(v))
	return out


static func cells_from_solution(level: Dictionary) -> Array:
	var out: Array = []
	for v in solution_values(level):
		out.append(1 if v == 1 else 0)
	return out


static func is_open_lamp(level: Dictionary, cells: Array, idx: int) -> bool:
	if idx < 0 or idx >= cell_count(level) or is_wall(level, idx):
		return false
	return idx < cells.size() and int(cells[idx]) == 1


static func cell_value(level: Dictionary, cells: Array, r: int, c: int) -> int:
	var n := grid_size(level)
	var idx := r * n + c
	if r < 0 or r >= n or c < 0 or c >= n or idx >= cells.size():
		return 0
	return int(cells[idx])


static func toggle_cell(level: Dictionary, cells: Array, idx: int) -> Array:
	var out: Array = []
	for v in cells:
		out.append(int(v))
	var n := grid_size(level)
	if n <= 0 or idx < 0 or idx >= n * n or is_wall(level, idx):
		return out
	out[idx] = 0 if int(out[idx]) == 1 else 1
	return out


static func is_lit(level: Dictionary, cells: Array, idx: int) -> bool:
	var n := grid_size(level)
	if n <= 0 or idx < 0 or idx >= n * n or is_wall(level, idx):
		return true
	var r := int(idx / n)
	var c := idx % n
	if idx < cells.size() and int(cells[idx]) == 1:
		return true
	for dr in [-1, 1]:
		var rr: int = r + int(dr)
		while rr >= 0 and rr < n:
			var j: int = rr * n + c
			if is_wall(level, j):
				break
			if j < cells.size() and int(cells[j]) == 1:
				return true
			rr += int(dr)
	for dc in [-1, 1]:
		var cc: int = c + int(dc)
		while cc >= 0 and cc < n:
			var j2: int = r * n + cc
			if is_wall(level, j2):
				break
			if j2 < cells.size() and int(cells[j2]) == 1:
				return true
			cc += int(dc)
	return false


static func lit_map(level: Dictionary, cells: Array) -> Array:
	var n := grid_size(level)
	var out: Array = []
	for i in range(n * n):
		out.append(is_lit(level, cells, i))
	return out


static func adjacent_bulbs(level: Dictionary, cells: Array, idx: int) -> int:
	var n := grid_size(level)
	if idx < 0 or idx >= n * n:
		return 0
	var r := int(idx / n)
	var c := idx % n
	var count := 0
	for d in [[-1, 0], [1, 0], [0, -1], [0, 1]]:
		var rr: int = r + int(d[0])
		var cc: int = c + int(d[1])
		if rr >= 0 and rr < n and cc >= 0 and cc < n:
			var j: int = rr * n + cc
			if not is_wall(level, j) and j < cells.size() and int(cells[j]) == 1:
				count += 1
	return count


static func is_solved(level: Dictionary, cells: Array) -> bool:
	var n := grid_size(level)
	if n <= 0 or cells.size() != n * n:
		return false
	# Lamps only on open cells.
	for i in range(n * n):
		if is_wall(level, i) and int(cells[i]) != 0:
			return false
	# No touching lamps.
	for r in range(n):
		for c in range(n):
			var idx := r * n + c
			if is_wall(level, idx) or int(cells[idx]) != 1:
				continue
			if r + 1 < n and not is_wall(level, (r + 1) * n + c) and int(cells[(r + 1) * n + c]) == 1:
				return false
			if c + 1 < n and not is_wall(level, r * n + c + 1) and int(cells[r * n + c + 1]) == 1:
				return false
	# Every wall has its exact count.
	for i in range(n * n):
		if not is_wall(level, i):
			continue
		if adjacent_bulbs(level, cells, i) != wall_clue(level, i):
			return false
	# Every open cell is lit.
	for i in range(n * n):
		if is_wall(level, i):
			continue
		if not is_lit(level, cells, i):
			return false
	return true


static func matches_solution(level: Dictionary, cells: Array) -> bool:
	var sol := solution_values(level)
	if cells.size() != sol.size():
		return false
	for i in range(sol.size()):
		if (1 if int(cells[i]) == 1 else 0) != int(sol[i]):
			return false
	return true


static func first_conflict(level: Dictionary, cells: Array) -> String:
	var n := grid_size(level)
	if n <= 0 or cells.size() != n * n:
		return "THE FLOOR IS NOT READY."
	for i in range(n * n):
		if is_wall(level, i) and int(cells[i]) != 0:
			return "A LAMP CANNOT SIT ON A WALL."
	for r in range(n):
		for c in range(n):
			var idx := r * n + c
			if is_wall(level, idx) or int(cells[idx]) != 1:
				continue
			if r + 1 < n and not is_wall(level, (r + 1) * n + c) and int(cells[(r + 1) * n + c]) == 1:
				return "TWO LAMPS TOUCH AT ROW %d COL %d." % [r + 1, c + 1]
			if c + 1 < n and not is_wall(level, r * n + c + 1) and int(cells[r * n + c + 1]) == 1:
				return "TWO LAMPS TOUCH AT ROW %d COL %d." % [r + 1, c + 1]
	for i in range(n * n):
		if not is_wall(level, i):
			continue
		var got := adjacent_bulbs(level, cells, i)
		var want := wall_clue(level, i)
		if got != want:
			return "WALL ROW %d COL %d: %d LAMPS, NEEDS %d." % [int(i / n) + 1, i % n + 1, got, want]
	for i in range(n * n):
		if is_wall(level, i):
			continue
		if not is_lit(level, cells, i):
			return "ROW %d COL %d IS STILL DARK." % [int(i / n) + 1, i % n + 1]
	return "NO CONFLICT YET."


static func hint_index(level: Dictionary, cells: Array) -> int:
	var sol := solution_values(level)
	for i in range(sol.size()):
		if is_wall(level, i):
			continue
		var cur := 1 if (i < cells.size() and int(cells[i]) == 1) else 0
		if cur != int(sol[i]):
			return i
	return -1


static func hint_action(level: Dictionary, cells: Array, idx: int) -> String:
	if idx < 0 or idx >= cell_count(level) or is_wall(level, idx):
		return ""
	var cur := 1 if (idx < cells.size() and int(cells[idx]) == 1) else 0
	var want := int(solution_values(level)[idx])
	if want == cur:
		return ""
	return "ADD A LAMP" if want == 1 else "REMOVE THIS LAMP"


static func rating_for(taps: int, par: int) -> String:
	if taps <= par:
		return RATING_CLEAN
	if taps <= par + 4:
		return RATING_STEADY
	return RATING_LATE


static func rating_rank(r: String) -> int:
	if r == RATING_CLEAN:
		return 3
	if r == RATING_STEADY:
		return 2
	if r == RATING_LATE:
		return 1
	return 0


static func first_unsolved(levels: Array, solved: Dictionary) -> int:
	for i in range(levels.size()):
		var lv: Dictionary = levels[i]
		if not bool(solved.get(str(int(lv.get("id", i))), false)):
			return i
	return 0


static func first_unsolved_in_chapter(levels: Array, solved: Dictionary, chapter: int) -> int:
	var first_in_ch := -1
	for i in range(levels.size()):
		var lv: Dictionary = levels[i]
		if int(lv.get("chapter", -1)) != chapter:
			continue
		if first_in_ch < 0:
			first_in_ch = i
		if not bool(solved.get(str(int(lv.get("id", i))), false)):
			return i
	return first_in_ch if first_in_ch >= 0 else 0


static func count_solved(levels: Array, solved: Dictionary) -> int:
	var n := 0
	for lv in levels:
		if bool(solved.get(str(int((lv as Dictionary).get("id", -1))), false)):
			n += 1
	return n


static func count_seen_notes(notes: Array, seen: Dictionary) -> int:
	var n := 0
	for note in notes:
		if bool(seen.get(str((note as Dictionary).get("id", "")), false)):
			n += 1
	return n


static func level_by_id(levels: Array, id: int) -> int:
	for i in range(levels.size()):
		if int((levels[i] as Dictionary).get("id", -1)) == id:
			return i
	return -1
