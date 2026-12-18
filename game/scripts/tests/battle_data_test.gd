extends Control
## Validates the combat .tres files and estimates balance (issue #12).

const MOVES_DIR := "res://resources/moves/"
const CREATURES_DIR := "res://resources/creatures/"

## Placeholder player HP until #10 defines it.
const REFERENCE_PLAYER_HP := 150
const PLAYER_MOVE_IDS: Array[StringName] = [&"recycle", &"uv_filter", &"firewall", &"compost"]

## Turns needed to win with the best move.
const COMMON_TURNS := Vector2i(3, 5)
const BOSS_TURNS := Vector2i(5, 8)

var _lines: PackedStringArray = []
var _errors := 0

@onready var _output: Label = %Output


func _ready() -> void:
	var moves := _load_all(MOVES_DIR)
	var creatures := _load_all(CREATURES_DIR)

	_log("== Moves (%d) ==" % moves.size())
	for move: MoveData in moves.values():
		_validate_move(move)

	_log("")
	_log("== Creatures (%d) ==" % creatures.size())
	for creature: CreatureData in creatures.values():
		_validate_creature(creature)

	var player_moves: Array[MoveData] = []
	for move_id in PLAYER_MOVE_IDS:
		if moves.has(move_id):
			player_moves.append(moves[move_id])
		else:
			_fail("Missing player move '%s'" % move_id)

	_log("")
	_log("== Balance (reference player HP: %d) ==" % REFERENCE_PLAYER_HP)
	for creature: CreatureData in creatures.values():
		_check_balance(creature, player_moves)

	_log("")
	_log("RESULT: %s (%d errors)" % ["OK" if _errors == 0 else "FAIL", _errors])
	_output.text = "\n".join(_lines)


func _load_all(dir_path: String) -> Dictionary:
	var result := {}
	for file_name in ResourceLoader.list_directory(dir_path):
		if not file_name.ends_with(".tres"):
			continue
		var res := load(dir_path + file_name)
		if res == null:
			_fail("Could not load %s" % file_name)
			continue
		if res.get("id") != StringName(file_name.get_basename()):
			_fail("%s: id does not match the file name" % file_name)
		result[res.id] = res
	return result


func _validate_move(move: MoveData) -> void:
	_log("%-26s %-10s power %3d  accuracy %3d%%" % [
		move.display_name, TypeChart.MoveType.keys()[move.type], move.power, move.accuracy])
	if move.display_name.is_empty() or move.description.is_empty() or move.use_message.is_empty():
		_fail("%s: missing name, description or use message" % move.id)


func _validate_creature(creature: CreatureData) -> void:
	_log("%-16s %-8s hp %3d  zone %d  boss %s  moves %d" % [
		creature.display_name, TypeChart.CreatureType.keys()[creature.type],
		creature.max_hp, creature.zone, "yes" if creature.is_boss else "no", creature.moves.size()])
	if creature.display_name.is_empty() or creature.sprite == null:
		_fail("%s: missing name or sprite" % creature.id)
	if creature.moves.is_empty() or creature.moves.has(null):
		_fail("%s: move list is empty or has gaps" % creature.id)


## Compares the best move against using only neutral moves.
func _check_balance(enemy: CreatureData, player_moves: Array[MoveData]) -> void:
	if player_moves.is_empty() or enemy.moves.is_empty():
		return
	var enemy_damage := 0.0
	for move in enemy.moves:
		enemy_damage += _expected_damage(move, TypeChart.CreatureType.GUARDIAN)
	enemy_damage /= enemy.moves.size()

	var best := 0.0
	var best_neutral := 0.0
	var best_name := ""
	for move in player_moves:
		var damage := _expected_damage(move, enemy.type)
		if damage > best:
			best = damage
			best_name = move.display_name
		if TypeChart.get_multiplier(move.type, enemy.type) == TypeChart.NEUTRAL:
			best_neutral = maxf(best_neutral, damage)

	var turns := ceili(enemy.max_hp / best)
	var neutral_turns := ceili(enemy.max_hp / best_neutral)
	var taken := turns * enemy_damage
	var neutral_taken := neutral_turns * enemy_damage
	var target := BOSS_TURNS if enemy.is_boss else COMMON_TURNS

	_log("%s: with %s wins in %d turns (target %d-%d) and takes ~%d damage" % [
		enemy.display_name, best_name, turns, target.x, target.y, roundi(taken)])
	_log("    with neutral moves only: %d turns and ~%d damage" % [
		neutral_turns, roundi(neutral_taken)])

	if turns < target.x or turns > target.y:
		_fail("%s: turns outside the target" % enemy.id)
	if taken >= REFERENCE_PLAYER_HP:
		_fail("%s: cannot be won with the best move" % enemy.id)
	if enemy.is_boss and neutral_taken < REFERENCE_PLAYER_HP:
		_fail("%s: the boss can be beaten without the right type (trivial)" % enemy.id)


func _expected_damage(move: MoveData, target_type: TypeChart.CreatureType) -> float:
	return move.power * TypeChart.get_multiplier(move.type, target_type) * move.accuracy / 100.0


func _log(text: String) -> void:
	print(text)
	_lines.append(text)


func _fail(text: String) -> void:
	_errors += 1
	_log("ERROR: " + text)
