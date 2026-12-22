extends Node2D
## Automatic check of the player combat. Run headless:
## godot --headless --path game res://scenes/tests/combat_test.tscn

@onready var _player: Player = $PlayerTest/Player
@onready var _combat: PlayerCombat = $PlayerTest/Player/Combat
@onready var _dummy: StaticBody2D = $PlayerTest/Dummy

var _taken: Array[float] = []
var _failures := 0


func _ready() -> void:
	_dummy.set_physics_process(false)
	_player.damaged.connect(func(amount: float) -> void: _taken.append(amount))
	_dummy.position = _player.position + Vector2(20, 0)
	_player.facing_direction = Vector2.RIGHT
	await _wait(0.1)

	# Combo: 16, 16, 22.4 and only the third pushes.
	var start_x := _dummy.position.x
	for expected: float in [16.0, 16.0, 22.4]:
		await _tap(&"attack")
		await _wait(0.35)
		_check(is_equal_approx(_dummy.last_damage, expected), "hit of %s, got %s" % [expected, _dummy.last_damage])
	_check(is_equal_approx(_dummy.total_damage, 54.4), "each hit lands once, total %s" % _dummy.total_damage)
	_check(absf(_dummy.position.x - start_x - 16.0) < 1.0, "finisher pushes 16 px")

	# Dodge: 48 px and no second dodge during the cooldown.
	_dummy.position = Vector2(20, 20)
	_player.facing_direction = Vector2.LEFT
	start_x = _player.position.x
	await _tap(&"dodge")
	await _wait(0.3)
	_check(absf(start_x - _player.position.x - 48.0) < 1.0, "dodge moves 48 px, moved %s" % (start_x - _player.position.x))
	await _tap(&"dodge")
	_check(_combat.state == PlayerCombat.State.FREE, "dodge has a cooldown")

	# Damage: half from the front, full from behind, invulnerable afterwards.
	Input.action_press(&"defend")
	await _wait(0.1)
	_player.take_damage(10.0, _player.global_position + Vector2.LEFT * 20)
	_player.take_damage(10.0, _player.global_position)
	await _wait(0.7)
	_player.take_damage(10.0, _player.global_position + Vector2.RIGHT * 20)
	Input.action_release(&"defend")
	_check(_taken == [5.0, 10.0], "front 5, back 10, got %s" % [_taken])

	print("combat_test: %s" % ("OK" if _failures == 0 else "%d FAILED" % _failures))
	if DisplayServer.get_name() == "headless":
		get_tree().quit(mini(_failures, 1))


func _tap(action: StringName) -> void:
	Input.action_press(action)
	await _wait(0.05)
	Input.action_release(action)


func _wait(seconds: float) -> void:
	for frame in roundi(seconds * Engine.physics_ticks_per_second):
		await get_tree().physics_frame


func _check(passed: bool, message: String) -> void:
	if not passed:
		_failures += 1
		printerr("FAILED: " + message)
