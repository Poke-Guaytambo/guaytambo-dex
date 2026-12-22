extends Control
## Validates the enemy, creature and move resources (issue #35).

const MOVES_DIR := "res://resources/moves/"
const CREATURES_DIR := "res://resources/creatures/"
const ENEMIES_DIR := "res://resources/enemies/"

const PROTOTYPE_MOVE_IDS: Array[StringName] = [
	&"recycle", &"uv_filter", &"firewall", &"compost",
	&"bottle_slam", &"microplastic_rain", &"vine_tangle", &"toxic_spores",
]
const PROTOTYPE_CREATURE_IDS: Array[StringName] = [&"plastic_golem", &"toxic_weed"]
const DEMO_ENEMY_IDS: Array[StringName] = [
	&"paper", &"trash", &"mushroom", &"leaf", &"vine", &"pigeon", &"feather",
	&"special_paper_giant", &"special_mold", &"special_leaf_alpha",
	&"boss_pigeon", &"boss_mold_phase1", &"boss_mold_phase2",
]

var _lines: PackedStringArray = []
var _errors := 0

@onready var _output: Label = %Output


func _ready() -> void:
	var moves := _load_all(MOVES_DIR, MoveData)
	var creatures := _load_all(CREATURES_DIR, CreatureData)
	var enemies := _load_all(ENEMIES_DIR, EnemyData)

	_log("== Moves (%d) ==" % moves.size())
	for move: MoveData in moves.values():
		_validate_move(move)

	_log("")
	_log("== Creatures (%d) ==" % creatures.size())
	for creature: CreatureData in creatures.values():
		_validate_creature(creature, moves)

	_log("")
	_log("== Enemies (%d) ==" % enemies.size())
	for enemy: EnemyData in enemies.values():
		_validate_enemy(enemy, moves)

	for move_id in PROTOTYPE_MOVE_IDS:
		if not moves.has(move_id):
			_fail("Missing prototype move '%s'" % move_id)
	for creature_id in PROTOTYPE_CREATURE_IDS:
		if not creatures.has(creature_id):
			_fail("Missing prototype creature '%s'" % creature_id)
	for enemy_id in DEMO_ENEMY_IDS:
		if not enemies.has(enemy_id):
			_fail("Missing demo enemy '%s'" % enemy_id)

	_log("")
	_log("RESULT: %s (%d errors)" % ["OK" if _errors == 0 else "FAIL", _errors])
	_output.text = "\n".join(_lines)


func _load_all(dir_path: String, data_script: Script) -> Dictionary[StringName, Resource]:
	var result: Dictionary[StringName, Resource] = {}
	var file_names := ResourceLoader.list_directory(dir_path)
	file_names.sort()
	for file_name in file_names:
		if not file_name.ends_with(".tres"):
			continue
		var resource := load(dir_path + file_name)
		if resource == null or resource.get_script() != data_script:
			_fail("Invalid resource at %s%s" % [dir_path, file_name])
			continue
		var expected_id := StringName(file_name.get_basename())
		if resource.get("id") != expected_id:
			_fail("%s: id does not match the file name" % file_name)
			continue
		result[expected_id] = resource
	return result


func _validate_move(move: MoveData) -> void:
	_log("%-26s power %3d  accuracy %3d%%" % [
		move.display_name, move.power, move.accuracy])
	if move.display_name.is_empty() or move.description.is_empty() or move.use_message.is_empty():
		_fail("%s: missing name, description or use message" % move.id)
	if move.power < 1 or move.power > 100 or move.accuracy < 1 or move.accuracy > 100:
		_fail("%s: power or accuracy is outside the valid range" % move.id)


func _validate_creature(creature: CreatureData, moves: Dictionary[StringName, Resource]) -> void:
	_log("%-16s hp %3d  zone %d  boss %s  moves %d" % [
		creature.display_name, creature.max_hp, creature.zone,
		"yes" if creature.is_boss else "no", creature.moves.size()])
	if creature.display_name.is_empty() or creature.sprite == null:
		_fail("%s: missing name or sprite" % creature.id)
	if creature.max_hp < 1 or creature.max_hp > 999 or creature.zone < 1 or creature.zone > 4:
		_fail("%s: health or zone is outside the valid range" % creature.id)
	_validate_move_list(creature.id, creature.moves, moves)


func _validate_enemy(enemy: EnemyData, moves: Dictionary[StringName, Resource]) -> void:
	_log("%s [%s]" % [enemy.display_name, enemy.id])
	_log("  hp %d  damage %d  defense %d  speed %.0f  xp %d  shards %d-%d  moves %d" % [
		enemy.max_hp, enemy.damage, enemy.defense, enemy.speed, enemy.xp,
		enemy.shards_min, enemy.shards_max, enemy.moves.size()])
	if enemy.display_name.is_empty():
		_fail("%s: missing display name" % enemy.id)
	if enemy.max_hp < 1 or enemy.damage < 0 or enemy.defense < 0 or enemy.speed < 0.0:
		_fail("%s: invalid combat statistics" % enemy.id)
	if (enemy.xp < 0 or enemy.shards_min < 0 or enemy.shards_max < enemy.shards_min
			or enemy.shards_max > 99999):
		_fail("%s: invalid experience or shard rewards" % enemy.id)
	_validate_move_list(enemy.id, enemy.moves, moves)


func _validate_move_list(owner_id: StringName, move_list: Array[MoveData], moves: Dictionary[StringName, Resource]) -> void:
	if move_list.is_empty() or move_list.has(null):
		_fail("%s: move list is empty or has gaps" % owner_id)
		return
	for move in move_list:
		if moves.get(move.id) != move:
			_fail("%s: move '%s' is missing from the move catalog" % [owner_id, move.id])


func _log(text: String) -> void:
	print(text)
	_lines.append(text)


func _fail(text: String) -> void:
	_errors += 1
	_log("ERROR: " + text)
