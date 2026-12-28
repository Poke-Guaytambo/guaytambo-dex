extends Node2D
## Playable scene for picking up, viewing and using every consumable (issue #46).
##
## shortcut: health and energy live here, use the player stats once issue #42 adds them.

const MAX_HEALTH := 100
const MAX_ENERGY := 50

var _health := 10
var _energy := 5
var _last_used := "ninguno"

@onready var _player: Player = $Player
@onready var _camera: PlayerCamera = $Player/Camera2D
@onready var _status: Label = $Hud/Panel/Status


func _ready() -> void:
	_camera.set_limits(Rect2(0, 0, 480, 270))
	Inventory.item_used.connect(_on_item_used)


func _process(_delta: float) -> void:
	_status.text = "Vida: %d/%d · Energía: %d/%d · Velocidad: %.0f · Último usado: %s" % [
		_health, MAX_HEALTH, _energy, MAX_ENERGY, _player.get_speed(), _last_used,
	]


func _on_item_used(item: ItemData) -> void:
	_health = mini(_health + item.health, MAX_HEALTH)
	_energy = mini(_energy + item.energy, MAX_ENERGY)
	_last_used = item.display_name
