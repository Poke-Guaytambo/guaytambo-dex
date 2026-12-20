extends Node2D
## Manual test scene for the player camera and its sector limits.

const TILE_SIZE := 16
const MAP_SIZE_TILES := Vector2i(120, 34)
const MAP_RECT := Rect2(Vector2.ZERO, Vector2(MAP_SIZE_TILES * TILE_SIZE))
const VIEWPORT_SIZE := Vector2(480, 270)

@onready var _camera: PlayerCamera = $Player/Camera2D
@onready var _player: Player = $Player


func _ready() -> void:
	_camera.set_limits(MAP_RECT)
	assert(_camera.limit_left == floori(MAP_RECT.position.x))
	assert(_camera.limit_top == floori(MAP_RECT.position.y))
	assert(_camera.limit_right == ceili(MAP_RECT.end.x))
	assert(_camera.limit_bottom == ceili(MAP_RECT.end.y))
	_check_view_at(Vector2(-100, -100))
	_check_view_at(Vector2(MAP_RECT.end.x + 100, -100))
	_check_view_at(Vector2(-100, MAP_RECT.end.y + 100))
	_check_view_at(MAP_RECT.end + Vector2(100, 100))
	_player.global_position = MAP_RECT.get_center()
	_camera.force_update_scroll()


func _check_view_at(player_position: Vector2) -> void:
	_player.global_position = player_position
	_camera.force_update_scroll()
	var visible_rect := Rect2(
		_camera.get_screen_center_position() - VIEWPORT_SIZE / 2.0,
		VIEWPORT_SIZE
	)
	assert(MAP_RECT.encloses(visible_rect), "Camera view escaped the map at %s." % player_position)
