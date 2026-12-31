class_name EnemyBase
extends CharacterBody2D
## Shared behavior for real-time enemies. Inherited scenes define the attack.

signal defeated(enemy_data: EnemyData, defeat_position: Vector2)

enum State { PATROL, ALERT, CHASE, ATTACK, STUNNED }

const PATROL_RADIUS := 48.0
const DETECTION_RADIUS := 96.0
const ALERT_RADIUS := 64.0
const PURSUIT_RADIUS := 160.0
const PURSUIT_TIMEOUT := 3.0
const ATTACK_WARNING_TIME := 0.4
const ATTACK_RECOVERY_TIME := 1.2
const HIT_FLASH_TIME := 0.1

@export var data: EnemyData
@export var player: Player

var state := State.PATROL
var health := 0.0

var _home := Vector2.ZERO
var _patrol_side := 1.0
var _alerted := false
var _outside_pursuit_time := 0.0
var _warning_left := 0.0
var _recovery_left := 0.0
var _stun_left := 0.0
var _hit_flash_left := 0.0

@onready var _visuals: Node2D = $Visuals


func _ready() -> void:
	_home = global_position
	if data == null:
		set_physics_process(false)
		return
	health = data.max_hp


func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO
	_recovery_left = maxf(_recovery_left - delta, 0.0)
	_hit_flash_left = maxf(_hit_flash_left - delta, 0.0)
	if _alerted:
		_update_pursuit(delta)

	match state:
		State.PATROL:
			_patrol(delta)
		State.ALERT:
			state = State.CHASE
		State.CHASE:
			_chase(delta)
		State.ATTACK:
			_update_attack(delta)
		State.STUNNED:
			_stun_left -= delta
			if _stun_left <= 0.0:
				state = State.CHASE if _alerted else State.PATROL

	if move_and_slide() and state == State.PATROL:
		_patrol_side = -_patrol_side
	_update_visuals()


## Receives the damage and displacement sent by PlayerCombat.
func take_hit(damage: float, push: Vector2) -> void:
	if health <= 0.0 or damage <= 0.0:
		return
	health = maxf(health - damage, 0.0)
	if health == 0.0:
		set_physics_process(false)
		PlayerStats.add_xp(data.xp)
		defeated.emit(data, global_position)
		queue_free()
		return

	_hit_flash_left = HIT_FLASH_TIME
	if push != Vector2.ZERO:
		move_and_collide(push)


## Interrupts the current action. Longer active stuns take precedence.
func stun(duration: float) -> void:
	if health <= 0.0 or duration <= 0.0:
		return
	state = State.STUNNED
	_stun_left = maxf(_stun_left, duration)
	velocity = Vector2.ZERO


func _patrol(delta: float) -> void:
	if is_instance_valid(player) and global_position.distance_to(player.global_position) <= DETECTION_RADIUS:
		_receive_alert(player)
		for node: Node in get_tree().get_nodes_in_group(&"enemies"):
			var enemy := node as EnemyBase
			if enemy != null and global_position.distance_to(enemy.global_position) <= ALERT_RADIUS:
				enemy._receive_alert(player)
		return

	var destination := _home + Vector2.RIGHT * _patrol_side * PATROL_RADIUS
	if global_position.is_equal_approx(destination):
		_patrol_side = -_patrol_side
		destination = _home + Vector2.RIGHT * _patrol_side * PATROL_RADIUS
	velocity = (destination - global_position).limit_length(data.speed * 0.5 * delta) / delta


func _receive_alert(target: Player) -> void:
	if health <= 0.0 or _alerted:
		return
	player = target
	_alerted = true
	_outside_pursuit_time = 0.0
	if state != State.STUNNED:
		state = State.ALERT


func _update_pursuit(delta: float) -> void:
	if is_instance_valid(player):
		if global_position.distance_to(player.global_position) <= PURSUIT_RADIUS:
			_outside_pursuit_time = 0.0
			return
		_outside_pursuit_time += delta
		if _outside_pursuit_time < PURSUIT_TIMEOUT:
			return

	_alerted = false
	if state != State.STUNNED:
		state = State.PATROL


func _chase(delta: float) -> void:
	if is_zero_approx(_recovery_left) and _can_attack():
		state = State.ATTACK
		_warning_left = ATTACK_WARNING_TIME
		_aim_attack()
		return

	velocity = (player.global_position - global_position).limit_length(data.speed * delta) / delta


func _update_attack(delta: float) -> void:
	if _warning_left > 0.0:
		_warning_left = maxf(_warning_left - delta, 0.0)
		if not is_zero_approx(_warning_left):
			return
		_warning_left = 0.0
	if _perform_attack(delta) and state == State.ATTACK:
		state = State.CHASE
		_recovery_left = ATTACK_RECOVERY_TIME


func _update_visuals() -> void:
	var warning_visible := state == State.ATTACK and int(ceil(_warning_left * 10.0)) % 2 == 0
	if warning_visible and _warning_left > 0.0:
		_visuals.modulate = Color(1.0, 0.45, 0.45, 0.65)
	elif _hit_flash_left > 0.0:
		_visuals.modulate = Color(1.7, 1.7, 1.7)
	else:
		_visuals.modulate = Color.WHITE


## Override to check the range and conditions for this enemy's attack.
func _can_attack() -> bool:
	return false


## Override to prepare the attack when the warning begins.
func _aim_attack() -> void:
	pass


## Runs after the warning. Return true once the attack finishes.
func _perform_attack(_delta: float) -> bool:
	return true
