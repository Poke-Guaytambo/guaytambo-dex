class_name PlayerCombat
extends Node2D
## Real-time combat of the player: combo, dodge, defense and damage taken
## (docs/DISENO.md, section 8.2).
##
## Anything hittable is a body or area on physics layer 3 with
## `take_hit(damage: float, push: Vector2)`.

enum State { FREE, ATTACK, DODGE, DEFEND, HURT }

const HITTABLE_MASK := 1 << 2
const COMBO_MULTIPLIERS: Array[float] = [1.0, 1.0, 1.4]
const SWING_TIME := 0.18 # Not in the design: how long each hit locks the player.
const HIT_TIME := 0.1
const COMBO_WINDOW := 0.4
const INPUT_BUFFER := 0.15
const HIT_DEPTH := 20.0
const HIT_WIDTH := 24.0
const HIT_CENTER := Vector2(0, -10)
const HIT_REACH := 16.0
const FINISHER_PUSH := 16.0
const DODGE_DISTANCE := 48.0
const DODGE_TIME := 0.2
const DODGE_COOLDOWN := 0.8
const DEFEND_SPEED := 30.0
const KNOCKBACK := 12.0
const KNOCKBACK_TIME := 0.15
const HURT_INVULNERABILITY := 0.6
const EPSILON := 0.001

## Weapon power (broom, 6) + level 1 power (10).
## shortcut: fixed value, read it from the player stats once issue #42 adds them.
@export var base_damage := 16.0

var state := State.FREE

var _time := 0.0
var _step := 0
var _queued := false
var _combo_left := 0.0
var _dodge_cooldown := 0.0
var _invulnerable := 0.0
var _blink := 0.0
var _knockback := Vector2.ZERO
var _already_hit: Array[Object] = []

@onready var _player: Player = get_parent()


## Returns true while combat controls the player's velocity and animation.
func update(delta: float, direction: Vector2) -> bool:
	_combo_left -= delta
	_dodge_cooldown -= delta
	_invulnerable -= delta
	_blink -= delta
	_player.modulate.a = 0.3 if _blink > 0.0 and int(_blink * 10.0) % 2 == 0 else 1.0
	queue_redraw()

	match state:
		State.ATTACK:
			_update_attack(delta)
		State.DODGE, State.HURT:
			_time -= delta
			if _time < -EPSILON:
				state = State.FREE
	if state == State.FREE or state == State.DEFEND:
		_read_actions(direction)

	match state:
		State.FREE:
			return false
		State.ATTACK:
			_player.velocity = Vector2.ZERO
		State.DODGE:
			_player.velocity = _player.facing_direction * (DODGE_DISTANCE / DODGE_TIME)
		State.HURT:
			_player.velocity = _knockback
		State.DEFEND:
			_player.velocity = direction * DEFEND_SPEED
			if direction != Vector2.ZERO:
				_player.facing_direction = direction
	return true


func take_damage(amount: float, source_position: Vector2) -> void:
	if _invulnerable > EPSILON:
		return
	var to_source := source_position - _player.global_position
	if state == State.DEFEND and _player.facing_direction.dot(to_source) >= 0.0:
		amount *= 0.5
	cancel()
	state = State.HURT
	_time = KNOCKBACK_TIME - get_physics_process_delta_time()
	_knockback = -to_source.normalized() * (KNOCKBACK / KNOCKBACK_TIME)
	_invulnerable = HURT_INVULNERABILITY
	_blink = HURT_INVULNERABILITY
	_player.play_animation(&"hurt")
	_player.damaged.emit(amount)


## Drops the current action and the combo.
func cancel() -> void:
	state = State.FREE
	_combo_left = 0.0
	_queued = false
	queue_redraw()


func _read_actions(direction: Vector2) -> void:
	if Input.is_action_just_pressed(&"dodge") and _dodge_cooldown <= EPSILON:
		if direction != Vector2.ZERO:
			_player.facing_direction = direction
		state = State.DODGE
		_time = DODGE_TIME - get_physics_process_delta_time()
		_dodge_cooldown = DODGE_COOLDOWN
		_invulnerable = maxf(_invulnerable, DODGE_TIME)
		_combo_left = 0.0
		_player.play_animation(&"dodge")
	elif Input.is_action_just_pressed(&"attack"):
		_start_attack(_step + 1 if _combo_left > 0.0 else 0)
	elif Input.is_action_pressed(&"defend"):
		state = State.DEFEND
		_player.play_animation(&"defend")
	else:
		state = State.FREE


func _start_attack(step: int) -> void:
	state = State.ATTACK
	_step = step
	_time = SWING_TIME
	_queued = false
	_already_hit.clear()
	_player.play_animation("attack_%s" % Player.ANIMATION_SUFFIXES[_player.facing_direction])


func _update_attack(delta: float) -> void:
	if Input.is_action_just_pressed(&"attack") and _time <= INPUT_BUFFER + EPSILON:
		_queued = true
	if _is_hit_active():
		_strike()
	_time -= delta
	if _time > EPSILON:
		return
	var last := _step == COMBO_MULTIPLIERS.size() - 1
	if _queued and not last:
		_start_attack(_step + 1)
	else:
		state = State.FREE
		_combo_left = 0.0 if last else COMBO_WINDOW


func _is_hit_active() -> bool:
	return state == State.ATTACK and SWING_TIME - _time < HIT_TIME - EPSILON


func _hit_transform() -> Transform2D:
	var facing := _player.facing_direction
	return Transform2D(facing.angle(), HIT_CENTER + facing * HIT_REACH)


func _strike() -> void:
	var shape := RectangleShape2D.new()
	shape.size = Vector2(HIT_DEPTH, HIT_WIDTH)
	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = global_transform * _hit_transform()
	query.collision_mask = HITTABLE_MASK
	query.collide_with_areas = true

	var push := Vector2.ZERO
	if _step == COMBO_MULTIPLIERS.size() - 1:
		push = _player.facing_direction * FINISHER_PUSH
	for hit in get_world_2d().direct_space_state.intersect_shape(query):
		var target: Object = hit.collider
		if target.has_method(&"take_hit") and not _already_hit.has(target):
			_already_hit.append(target)
			target.take_hit(base_damage * COMBO_MULTIPLIERS[_step], push)


## shortcut: placeholder feedback, remove when the final animations exist.
func _draw() -> void:
	if _is_hit_active():
		draw_set_transform_matrix(_hit_transform())
		draw_rect(Rect2(-HIT_DEPTH / 2, -HIT_WIDTH / 2, HIT_DEPTH, HIT_WIDTH), Color(1, 1, 1, 0.6))
	elif state == State.DEFEND:
		var facing := _player.facing_direction
		var center := HIT_CENTER + facing * 12.0
		draw_line(center + facing.orthogonal() * 10.0, center - facing.orthogonal() * 10.0, Color.CYAN, 2.0)
