class_name Player
extends CharacterBody2D
## Overworld player with 4-direction movement.
##
## Placeholder sprite sheet (`assets/overworld/player_placeholder.png`):
## - 96x128 px sheet with 32x32 px frames, 3 columns: idle, step A and step B.
## - Rows in order: down, left, right, up.
## - Animations: `idle_<direction>` and `walk_<direction>` (down, left, right, up).
## The final art only has to replace the PNG, keeping this format.
##
## The node origin is at the feet: the sprite uses offset (0, -16) and the
## collision is a small shape at (0, -4), so `y_sort` and the interaction
## RayCast start from the ground.
##
## API for other systems:
## - `facing_direction`: unit vector (UP, DOWN, LEFT or RIGHT) with the last
##   direction the character looked at. Used by the interaction system.
## - `set_can_move(value)`: blocks or resumes movement (dialogs and combat).
## - `take_damage(amount, source_position)`: hit from an enemy.
## - `damaged(amount)`: signal for whoever keeps the player's health.

## Emitted with the damage actually taken (after defending).
signal damaged(amount: float)

const SPEED := 60.0

## When several directions are pressed only one wins (no diagonals): the last
## key pressed has priority; releasing it goes back to the one still held.
const DIRECTIONS := {
	&"move_up": Vector2.UP,
	&"move_down": Vector2.DOWN,
	&"move_left": Vector2.LEFT,
	&"move_right": Vector2.RIGHT,
}

const ANIMATION_SUFFIXES := {
	Vector2.UP: "up",
	Vector2.DOWN: "down",
	Vector2.LEFT: "left",
	Vector2.RIGHT: "right",
}

## Last direction the character looked at (always a unit vector).
var facing_direction: Vector2 = Vector2.DOWN

var _movement_enabled := true
var _last_action: StringName = &""
var _speed_bonus := 0.0
var _speed_bonus_left := 0.0

@onready var _sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var _combat: PlayerCombat = $Combat
@onready var _interaction_ray: RayCast2D = $InteractionRay


func _ready() -> void:
	Inventory.item_used.connect(_on_item_used)
	_sprite.play("idle_%s" % ANIMATION_SUFFIXES[facing_direction])
	_update_interaction_ray()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed(&"interact") or not _movement_enabled:
		return
	get_viewport().set_input_as_handled()
	try_interact()


func _physics_process(delta: float) -> void:
	_speed_bonus_left = maxf(_speed_bonus_left - delta, 0.0)
	var direction := _read_direction()

	if _movement_enabled and _combat.update(delta, direction):
		move_and_slide()
		return

	if not _movement_enabled or direction == Vector2.ZERO:
		velocity = Vector2.ZERO
		_play_idle()
		return

	velocity = direction * get_speed()
	move_and_slide()
	facing_direction = direction
	_update_interaction_ray()
	play_animation("walk_%s" % ANIMATION_SUFFIXES[direction])


## Walking speed with the bonus of the last consumable, if it is still active.
func get_speed() -> float:
	return SPEED * (1.0 + _speed_bonus) if _speed_bonus_left > 0.0 else SPEED


## Allows or blocks movement. When blocked the character stops and goes back
## to idle, facing its last direction. Dialogs and combat use it to take control.
func set_can_move(value: bool) -> void:
	_movement_enabled = value
	if not _movement_enabled:
		velocity = Vector2.ZERO
		_combat.cancel()
		_play_idle()


## Tries to interact with the object directly in front of the player.
## Returns true when an Interactable received the interaction.
func try_interact() -> bool:
	if not _movement_enabled:
		return false
	_update_interaction_ray()
	_interaction_ray.force_raycast_update()
	if not _interaction_ray.is_colliding():
		return false
	var target := _interaction_ray.get_collider()
	if not target.has_method(&"interact"):
		return false
	target.interact(self)
	return true


## Ignored while invulnerable or while another system has control.
func take_damage(amount: float, source_position: Vector2) -> void:
	if _movement_enabled:
		_combat.take_damage(amount, source_position)


func play_animation(animation_name: StringName) -> void:
	if _sprite == null or _sprite.animation == animation_name:
		return
	_sprite.play(animation_name)


## shortcut: the bonus is lost if the player node is recreated (sector change).
## Move it to the player stats once issue #42 adds them.
func _on_item_used(item: ItemData) -> void:
	if item.speed_bonus > 0.0:
		_speed_bonus = item.speed_bonus
		_speed_bonus_left = item.speed_bonus_time


func _read_direction() -> Vector2:
	for action: StringName in DIRECTIONS:
		if Input.is_action_just_pressed(action):
			_last_action = action

	if _last_action != &"" and Input.is_action_pressed(_last_action):
		return DIRECTIONS[_last_action]

	for action: StringName in DIRECTIONS:
		if Input.is_action_pressed(action):
			_last_action = action
			return DIRECTIONS[action]

	_last_action = &""
	return Vector2.ZERO


func _play_idle() -> void:
	play_animation("idle_%s" % ANIMATION_SUFFIXES[facing_direction])


func _update_interaction_ray() -> void:
	if _interaction_ray == null:
		return
	_interaction_ray.target_position = facing_direction * 16.0
