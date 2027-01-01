extends Node
## Opens every conversation with both genders in the dialog box (issue #44). Run headless:
## godot --headless --path game res://scenes/tests/dialog_data_test.tscn

const PATHS: Array[String] = [
	"res://resources/dialogs/don_segundo.json",
	"res://resources/dialogs/rosita.json",
	"res://resources/dialogs/jambu.json",
]

@onready var _box: DialogBox = $DialogBox

var _failures := 0


func _ready() -> void:
	var count := 0
	for gender: StringName in [GameState.GENDER_MALE, GameState.GENDER_FEMALE]:
		GameState.player_gender = gender
		for path in PATHS:
			var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(path))
			for conversation: String in data:
				# The box rejects more than 6 pages or more than 3 lines of 60 characters.
				_check(_box.start_dialog(path, null, conversation), "%s %s %s" % [gender, path, conversation])
				for page: Dictionary in _box._pages:
					_check(not "{" in page["text"], "unresolved gender form: %s" % page["text"])
				_box._reset_dialog()
				count += 1

	# Each expression picks its own 48 x 48 cell of the portrait sheet.
	_box.start_dialog(PATHS[0], null, "reminder_quest_2")
	var portrait := _box._pages[0]["portrait"] as AtlasTexture
	_check(portrait != null and portrait.region.position.x == 144.0, "quest 2 reminder must show doubt")
	_box._reset_dialog()
	_box.start_dialog(PATHS[0], null, "broom")
	portrait = _box._pages[0]["portrait"] as AtlasTexture
	_check(portrait != null and portrait.region.position.x == 0.0, "no expression must mean neutral")
	_box._reset_dialog()

	var expected := {GameState.GENDER_MALE: "mijo", GameState.GENDER_FEMALE: "mija"}
	for gender: StringName in expected:
		GameState.player_gender = gender
		_check(expected[gender] in _box._apply_gender("Así es, {mijo|mija}."), "wrong form for %s" % gender)
	GameState.reset()

	print("dialog_data_test: %d conversations, %s" % [count, "OK" if _failures == 0 else "%d FAILED" % _failures])
	if DisplayServer.get_name() == "headless":
		get_tree().quit(mini(_failures, 1))


func _check(passed: bool, message: String) -> void:
	if not passed:
		_failures += 1
		printerr("FAILED: " + message)
