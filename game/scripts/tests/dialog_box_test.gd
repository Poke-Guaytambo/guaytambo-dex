extends Control
## Independent scene for testing a conversation and the interact action (issue #7).

const TEST_DIALOG_PATH := "res://resources/dialogs/test_dialog.json"

@onready var _dialog_box: DialogBox = %DialogBox
@onready var _status: Label = %Status


func _ready() -> void:
	_dialog_box.dialog_finished.connect(_on_dialog_finished)
	_start_test()


func _unhandled_input(event: InputEvent) -> void:
	if not _dialog_box.is_open() and event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		_start_test()


func _start_test() -> void:
	if _dialog_box.start_dialog(TEST_DIALOG_PATH):
		_status.text = "E o Enter: completa el texto o avanza al siguiente cuadro."
	else:
		_status.text = "No se pudo cargar la conversación de prueba."


func _on_dialog_finished() -> void:
	_status.text = "Conversación terminada. Pulsa E o Enter para repetir."
