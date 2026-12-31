extends SceneTree
## Headless rule test for Compile Errors: Dark Corner (Book 14).
## Verifies every stored campaign and daily floor, lamp toggling, wall locking,
## light coverage, all rule-failure branches, hint progression, ratings and
## progress helpers.
## Run: godot --headless --path . --quit-after 180000 --script tests/test_rules.gd

const E = preload("res://scripts/engine.gd")

var fails := 0
var checks := 0


func _ck(cond: bool, msg: String) -> void:
	checks += 1
	if not cond:
		fails += 1
		if fails <= 60:
			print("FAIL ", msg)


func _init() -> void:
	var raw := FileAccess.get_file_as_string("res://data/levels.json")
	var parsed = JSON.parse_string(raw)
	_ck(typeof(parsed) == TYPE_DICTIONARY, "levels.json parses")
	if typeof(parsed) != TYPE_DICTIONARY:
		_finish()
		return
	var data: Dictionary = parsed
	var levels: Array = data.get("levels", [])
	var daily: Array = data.get("daily", [])
	var chapters: Array = data.get("chapters", [])
	var notes: Array = data.get("notes", [])
	_ck(levels.size() == 90, "90 campaign floors")
	_ck(daily.size() == 366, "366 daily floors")
	_ck(chapters.size() == 6, "6 chapters")
	_ck(notes.size() == 8, "8 notes")
	for i in range(levels.size()):
		var lv: Dictionary = levels[i]
		_ck(int(lv.get("id", -1)) == i + 1, "campaign id %d" % (i + 1))
		_ck(int(lv.get("chapter", -1)) == int(i / 15), "campaign chapter %d" % i)
		_verify_floor(lv, "campaign %d" % (i + 1))
	for d in daily:
		_verify_floor(d as Dictionary, "daily %s" % str((d as Dictionary).get("key", "")))
	var keys := {}
	for d in daily:
		var k := str((d as Dictionary).get("key", ""))
		_ck(not keys.has(k), "unique daily key " + k)
		keys[k] = true
	_ck(keys.has("02-29") and keys.has("01-01") and keys.has("12-31"), "daily keys include leap day and year ends")
	var unlock_ids: Array = []
	for lv in levels:
		if str((lv as Dictionary).get("note", "")) != "":
			unlock_ids.append(int((lv as Dictionary).get("id", 0)))
	_ck(unlock_ids == [1, 16, 31, 46, 61, 76, 79, 90], "notes unlock at eight set floors")

	var lv0: Dictionary = levels[0]
	var start: Array = E.start_values(lv0)
	var sol: Array = E.solution_values(lv0)
	var n0: int = E.grid_size(lv0)
	_ck(start.size() == n0 * n0 and sol.size() == n0 * n0, "vector lengths")
	_ck(start != sol, "opening differs from answer")
	_ck(not E.is_solved(lv0, start), "opening not solved")
	_ck(E.is_solved(lv0, sol), "stored answer solves")
	_ck(E.matches_solution(lv0, sol), "matches_solution true at answer")
	_ck(not E.matches_solution(lv0, start), "matches_solution false at opening")
	_ck(E.first_conflict(lv0, sol) == "NO CONFLICT YET.", "solved floor has no conflict")
	_ck(not E.is_solved(lv0, sol.slice(0, sol.size() - 1)), "short vector rejected")
	_ck(not E.is_solved(lv0, []), "empty vector rejected")
	_ck(E.grid_size(lv0) == 5, "first floor is 5 x 5")
	_verify_failure_branches(levels, daily)
	_verify_hint_progress(levels[0], "campaign 1")
	_verify_hint_progress(levels[15], "campaign 16")
	_verify_hint_progress(levels[45], "campaign 46")
	_verify_hint_progress(levels[89], "campaign 90")
	_verify_hint_progress(daily[0], "daily 0")
	_verify_hint_progress(daily[182], "daily 182")
	_verify_hint_progress(daily[365], "daily 365")

	_ck(E.rating_for(6, 6) == E.RATING_CLEAN, "rating at par clean")
	_ck(E.rating_for(7, 6) == E.RATING_STEADY, "rating par+1 working")
	_ck(E.rating_for(10, 6) == E.RATING_STEADY, "rating par+4 working")
	_ck(E.rating_for(11, 6) == E.RATING_LATE, "rating par+5 heavy")
	_ck(E.rating_for(14, 6) == E.RATING_LATE, "rating budget heavy")
	_ck(E.rating_rank(E.RATING_CLEAN) > E.rating_rank(E.RATING_STEADY), "clean above working")
	_ck(E.rating_rank(E.RATING_STEADY) > E.rating_rank(E.RATING_LATE), "working above heavy")
	_ck(E.rating_rank(E.RATING_LATE) > E.rating_rank(""), "heavy above empty")

	var solved := {"1": true, "2": true, "16": true}
	_ck(E.count_solved(levels, solved) == 3, "count_solved")
	_ck(E.first_unsolved(levels, solved) == 2, "first_unsolved skips solved")
	_ck(E.first_unsolved_in_chapter(levels, solved, 0) == 2, "first unsolved chapter 0")
	_ck(E.first_unsolved_in_chapter(levels, solved, 1) == 16, "first unsolved chapter 1")
	_ck(E.count_seen_notes(notes, {"n01": true, "n03": true}) == 2, "count_seen_notes")
	_ck(E.level_by_id(levels, 90) == 89, "level_by_id 90")
	_ck(E.level_by_id(levels, 999) == -1, "level_by_id missing")
	_finish()


func _verify_floor(lv: Dictionary, label: String) -> void:
	var n: int = E.grid_size(lv)
	var walls: Array = lv.get("walls", [])
	var sol: Array = E.solution_values(lv)
	_ck(n >= 5 and n <= 7, label + " size")
	_ck(walls.size() == n * n, label + " walls length")
	_ck(sol.size() == n * n, label + " solution length")
	var wall_count := 0
	var bulb_count := 0
	for i in range(n * n):
		var w := int(walls[i])
		_ck(w == -1 or (w >= 0 and w <= 4), label + " wall value")
		_ck(int(sol[i]) == 0 or int(sol[i]) == 1, label + " solution bit")
		if w >= 0:
			_ck(int(sol[i]) == 0, label + " no lamp on wall")
			wall_count += 1
		else:
			if int(sol[i]) == 1:
				bulb_count += 1
	_ck(wall_count > 0, label + " has walls")
	_ck(bulb_count >= 4, label + " has lamps")
	_ck(int(lv.get("par", -1)) == bulb_count, label + " par equals lamps")
	_ck(int(lv.get("budget", -1)) == bulb_count + 8, label + " budget equals par + 8")
	_ck(E.is_solved(lv, sol), label + " stored solution passes rules")
	_ck(E.matches_solution(lv, sol), label + " solution matches")
	var opening: Array = E.start_values(lv)
	_ck(opening.size() == n * n, label + " opening length")
	_ck(not E.is_solved(lv, opening), label + " opening not solved")
	_ck(E.first_conflict(lv, opening) != "NO CONFLICT YET.", label + " opening has conflict")
	# Hint at opening points to first stored lamp and asks to add it.
	var hi: int = E.hint_index(lv, opening)
	var first_lamp := -1
	for i in range(n * n):
		if int(sol[i]) == 1:
			first_lamp = i
			break
	_ck(hi == first_lamp, label + " opening hint is first lamp")
	_ck(E.hint_action(lv, opening, hi) == "ADD A LAMP", label + " opening hint action add")
	# Toggling every cell is an involution; walls refuse to change.
	for i in range(n * n):
		var once: Array = E.toggle_cell(lv, opening, i)
		if E.is_wall(lv, i):
			_ck(once == opening, label + " wall refuses toggle %d" % i)
			_ck(E.hint_action(lv, opening, i) == "", label + " wall has no hint action %d" % i)
		else:
			_ck(int(once[i]) == 1, label + " open toggles on %d" % i)
			var twice: Array = E.toggle_cell(lv, once, i)
			_ck(twice == opening, label + " open toggle involution %d" % i)
	_ck(E.toggle_cell(lv, opening, -1) == opening, label + " negative index ignored")
	_ck(E.toggle_cell(lv, opening, n * n) == opening, label + " oversize index ignored")


func _verify_failure_branches(levels: Array, daily: Array) -> void:
	# Synthetic open 3 x 3 floor with no walls checks the dark-cell branch.
	var open3 := {"n": 3, "walls": [-1, -1, -1, -1, -1, -1, -1, -1, -1], "solution": [0, 0, 0, 0, 0, 0, 0, 0, 0], "par": 0, "budget": 8}
	var z: Array = E.start_values(open3)
	_ck(not E.is_solved(open3, z), "open floor without lamps unsolved")
	_ck(E.first_conflict(open3, z) == "ROW 1 COL 1 IS STILL DARK.", "dark branch names first cell")
	# A lamp on a wall is refused.
	var wall_lv := {"n": 3, "walls": [-1, -1, 0, -1, -1, -1, -1, -1, -1], "solution": [0, 0, 0, 0, 0, 0, 0, 0, 0], "par": 0, "budget": 8}
	var bad_wall := [0, 0, 1, 0, 0, 0, 0, 0, 0]
	_ck(not E.is_solved(wall_lv, bad_wall), "lamp on wall rejected")
	_ck(E.first_conflict(wall_lv, bad_wall) == "A LAMP CANNOT SIT ON A WALL.", "wall conflict branch")
	# Touching lamps branch.
	var touch := [0, 0, 0, 0, 0, 0, 0, 0, 0]
	touch[0] = 1
	touch[1] = 1
	_ck(not E.is_solved(open3, touch), "touching lamps rejected")
	_ck(E.first_conflict(open3, touch) == "TWO LAMPS TOUCH AT ROW 1 COL 1.", "touch conflict branch")
	# Wall underfill and overfill branches.
	var under := [0, 1, 0, 0, 0, 0, 0, 0, 0]
	_ck(not E.is_solved(wall_lv, under), "wall clue underfill rejected")
	_ck(E.first_conflict(wall_lv, under).begins_with("WALL ROW 1 COL 3:"), "wall conflict names wall")
	# Real-floor branches: adjacency, remove lamp, remove from numbered wall.
	for arr in [levels, daily]:
		for lv in arr:
			var n: int = E.grid_size(lv)
			var sol: Array = E.solution_values(lv)
			# Add an extra lamp next to a stored lamp if any non-solution open neighbour exists.
			var found_touch := false
			for r in range(n):
				for c in range(n):
					var i := r * n + c
					if E.is_wall(lv, i) or int(sol[i]) != 0:
						continue
					var adj := false
					for d in [[-1, 0], [1, 0], [0, -1], [0, 1]]:
						var rr: int = r + int(d[0])
						var cc: int = c + int(d[1])
						if rr >= 0 and rr < n and cc >= 0 and cc < n:
							var j := rr * n + cc
							if not E.is_wall(lv, j) and int(sol[j]) == 1:
								adj = true
					if adj:
						var extra: Array = E.toggle_cell(lv, sol, i)
						_ck(not E.is_solved(lv, extra), "extra touching lamp rejected")
						_ck(E.first_conflict(lv, extra).begins_with("TWO LAMPS TOUCH AT ROW "), "extra touching reports touch pair")
						_ck(E.hint_index(lv, extra) == i, "extra lamp is first hint diff")
						_ck(E.hint_action(lv, extra, i) == "REMOVE THIS LAMP", "extra lamp hint asks remove")
						found_touch = true
						break
				if found_touch:
					break
			_ck(found_touch, "each floor exposes a touching-lamp branch")
			# Remove the first stored lamp: floor must fail and report a wall or dark conflict.
			var first_lamp := -1
			for i in range(n * n):
				if int(sol[i]) == 1:
					first_lamp = i
					break
			var removed: Array = E.toggle_cell(lv, sol, first_lamp)
			_ck(not E.is_solved(lv, removed), "removing a lamp breaks the floor")
			_ck(E.hint_index(lv, removed) == first_lamp, "removed lamp is first hint diff")
			_ck(E.hint_action(lv, removed, first_lamp) == "ADD A LAMP", "removed lamp hint asks add")
			_ck(E.first_conflict(lv, removed) != "NO CONFLICT YET.", "removed lamp produces conflict")


func _verify_hint_progress(lv: Dictionary, label: String) -> void:
	var cur: Array = E.start_values(lv)
	var par: int = int(lv.get("par", 0))
	var steps := 0
	while true:
		var idx: int = E.hint_index(lv, cur)
		if idx < 0:
			break
		var act: String = E.hint_action(lv, cur, idx)
		_ck(act == "ADD A LAMP", label + " add-only path step %d" % steps)
		cur = E.toggle_cell(lv, cur, idx)
		steps += 1
		if steps > par + 2:
			break
	_ck(steps == par, label + " hint path uses par taps")
	_ck(E.matches_solution(lv, cur), label + " hint path reaches stored answer")
	_ck(E.is_solved(lv, cur), label + " hint path solves floor")
	_ck(E.hint_index(lv, cur) == -1, label + " solved hint index is -1")


func _finish() -> void:
	print("RULE CHECKS: %d assertions, %d failures" % [checks, fails])
	if fails > 0:
		print("RULE TEST FAIL")
		quit(1)
	else:
		print("RULE TEST PASS")
		quit(0)
