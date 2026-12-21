extends Control
## Independent scene for testing a conversation and the player movement lock (issue #7).

const TEST_DIALOG_PATH := "res://resources/dialogs/test_dialog.json"

@onready var _dialog_box: DialogBox = %DialogBox
@onready var _player: Player = %Player
@onready var _status: Label = %Status


func _ready() -> void:
	# The test area occupies a single screen, even when the player has a camera.
	var camera := _player.get_node_or_null("Camera2D") as Camera2D
	if camera != null and camera.has_method(&"set_limits"):
		camera.call(&"set_limits", get_viewport_rect())
		camera.force_update_scroll()
	_dialog_box.dialog_finished.connect(_on_dialog_finished)
	_status.text = "WASD o flechas para moverte. E o Enter para iniciar el diálogo."


func _unhandled_input(event: InputEvent) -> void:
	if not _dialog_box.is_open() and event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		_start_test()


func _start_test() -> void:
	if _dialog_box.start_dialog(TEST_DIALOG_PATH, _player):
		_status.text = "Movimiento bloqueado. E o Enter: completa o avanza el diálogo."
	else:
		_status.text = "No se pudo cargar la conversación de prueba."


func _on_dialog_finished() -> void:
	_status.text = "Conversación terminada. Puedes moverte. E o Enter para repetir."
