extends Node2D
## Manual and headless checks for front-facing interaction.

@onready var _player: Player = $Player
@onready var _front_object: Interactable = $FrontObject
@onready var _back_object: Interactable = $BackObject


func _ready() -> void:
	call_deferred("_run_checks")


func _run_checks() -> void:
	await get_tree().physics_frame
	_player.facing_direction = Vector2.RIGHT
	assert(_player.try_interact(), "The object in front should receive interaction.")
	assert(_front_object.interaction_count == 1)
	# The object behind is also present, but the right-facing ray must not hit it.
	assert(_back_object.interaction_count == 0)

	_player.set_can_move(false)
	_player.facing_direction = Vector2.LEFT
	assert(not _player.try_interact(), "Interaction must be ignored while movement is blocked.")
	assert(_front_object.interaction_count == 1)
	_player.set_can_move(true)
