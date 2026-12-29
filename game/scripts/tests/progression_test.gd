extends Node
## Automatic check of levels, experience and stats (issue #42). Run headless:
## godot --headless --path game res://scenes/tests/progression_test.tscn

var _level_ups: Array[int] = []
var _failures := 0


func _ready() -> void:
	PlayerStats.reset()
	PlayerStats.leveled_up.connect(func(level: int) -> void: _level_ups.append(level))
	_check_stats(1, [100, 50, 10, 5.0, 5])

	PlayerStats.add_xp(49)
	_check(PlayerStats.level == 1 and PlayerStats.xp == 49, "49 XP stays at level 1")
	PlayerStats.add_xp(11)
	_check(PlayerStats.level == 2 and PlayerStats.xp == 10, "leftover XP carries over")
	_check_stats(2, [112, 54, 12, 6.5, 6])

	PlayerStats.add_xp(-5)
	_check(PlayerStats.xp == 10, "negative XP is ignored")

	PlayerStats.add_xp(100000)
	_check(PlayerStats.level == 10 and PlayerStats.xp == 0, "level and XP stop at the cap")
	_check_stats(10, [208, 86, 28, 18.5, 14])
	_check(_level_ups == [2, 10], "one notice per gain, got %s" % [_level_ups])

	PlayerStats.reset()
	var enemy: EnemyBase = load("res://scenes/enemies/paper.tscn").instantiate()
	add_child(enemy)
	enemy.take_hit(1000.0, Vector2.ZERO)
	_check(PlayerStats.xp == 4, "defeating a paper enemy gives 4 XP, got %d" % PlayerStats.xp)
	PlayerStats.reset()

	print("progression_test: %s" % ("OK" if _failures == 0 else "%d FAILED" % _failures))
	if DisplayServer.get_name() == "headless":
		get_tree().quit(mini(_failures, 1))


## Expected: health, energy, power, defense and purification.
func _check_stats(level: int, expected: Array) -> void:
	var actual := [PlayerStats.max_health(), PlayerStats.max_energy(), PlayerStats.power(),
		PlayerStats.defense(), PlayerStats.purification()]
	_check(actual == expected, "stats at level %d: %s" % [level, actual])


func _check(passed: bool, message: String) -> void:
	if not passed:
		_failures += 1
		printerr("FAILED: " + message)
