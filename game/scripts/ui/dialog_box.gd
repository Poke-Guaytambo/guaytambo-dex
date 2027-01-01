class_name DialogBox
extends CanvasLayer
## Displays a conversation loaded from a JSON file in a fixed screen layer.

signal dialog_finished

const MAX_PAGES := 6
const MAX_LINES := 3
const MAX_CHARACTERS_PER_LINE := 60
const CHARACTERS_PER_SECOND := 36.0
## Order of the cells in an NPC portrait sheet; a sheet may stop before the last one.
const EXPRESSIONS: Array[String] = ["neutral", "contento", "preocupado", "duda"]

var _pages: Array[Dictionary] = []
var _page_index: int = 0
var _revealed_characters: float = 0.0
var _player: Player

@onready var _portrait: TextureRect = %Portrait
@onready var _speaker: Label = %Speaker
@onready var _dialog_text: Label = %DialogText
@onready var _placeholder_portrait: Texture2D = _portrait.texture


func _ready() -> void:
	hide()
	set_process(false)


## Opens a conversation and blocks the movement of the optional player until it ends.
## `conversation` picks one entry in files that group several by name.
## Returns false if one is already open or the data is invalid.
func start_dialog(dialog_path: String, player: Player = null, conversation: String = "") -> bool:
	if is_open():
		return false
	var pages := _load_dialog(dialog_path, conversation)
	if pages.is_empty():
		return false
	_pages = pages
	_page_index = 0
	_player = player
	if is_instance_valid(_player):
		_player.set_can_move(false)
	_show_page()
	show()
	return true


func is_open() -> bool:
	return not _pages.is_empty()


func _exit_tree() -> void:
	_reset_dialog()


func _process(delta: float) -> void:
	_revealed_characters += delta * CHARACTERS_PER_SECOND
	var character_count := floori(_revealed_characters)
	if character_count >= _dialog_text.text.length():
		_finish_typing()
	else:
		_dialog_text.visible_characters = character_count


func _input(event: InputEvent) -> void:
	if not is_open() or not event.is_action(&"interact"):
		return
	get_viewport().set_input_as_handled()
	if not event.is_action_pressed(&"interact"):
		return
	if _dialog_text.visible_characters != -1:
		_finish_typing()
	elif _page_index + 1 < _pages.size():
		_page_index += 1
		_show_page()
	else:
		_close_dialog()


func _show_page() -> void:
	var page: Dictionary = _pages[_page_index]
	_speaker.text = page["speaker"]
	_portrait.texture = page["portrait"]
	_dialog_text.text = page["text"]
	_dialog_text.visible_characters = 0
	_revealed_characters = 0.0
	set_process(true)


func _finish_typing() -> void:
	_dialog_text.visible_characters = -1
	set_process(false)


func _close_dialog() -> void:
	_reset_dialog()
	dialog_finished.emit()


func _reset_dialog() -> void:
	hide()
	set_process(false)
	_pages.clear()
	_page_index = 0
	if is_instance_valid(_player):
		_player.set_can_move(true)
	_player = null


## JSON files must be included in the non-resource filters when exporting the game.
func _load_dialog(dialog_path: String, conversation: String) -> Array[Dictionary]:
	var file := FileAccess.open(dialog_path, FileAccess.READ)
	if file == null:
		push_warning("Could not open dialog: %s" % dialog_path)
		return []
	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK:
		push_warning("Invalid dialog JSON (%s, line %d): %s" % [
			dialog_path, json.get_error_line(), json.get_error_message()])
		return []
	var data: Variant = json.data
	if data is Dictionary:
		data = data.get(conversation)
	if not data is Array:
		push_warning("Dialog must contain an array of pages: %s" % dialog_path)
		return []
	var entries: Array = data
	if entries.is_empty() or entries.size() > MAX_PAGES:
		push_warning("Dialog must contain between 1 and %d pages: %s" % [MAX_PAGES, dialog_path])
		return []

	var pages: Array[Dictionary] = []
	for index in range(entries.size()):
		var entry: Variant = entries[index]
		if not entry is Dictionary:
			push_warning("Invalid dialog page %d: %s" % [index + 1, dialog_path])
			return []
		var speaker: Variant = entry.get("speaker")
		var portrait_path: Variant = entry.get("portrait")
		var text: Variant = entry.get("text")
		if not (speaker is String and portrait_path is String and text is String):
			push_warning("Dialog page %d requires speaker, portrait and text strings: %s" % [
				index + 1, dialog_path])
			return []
		var wrapped_text := _wrap_text(_apply_gender(text))
		if wrapped_text.is_empty() or wrapped_text.get_slice_count("\n") > MAX_LINES:
			push_warning("Dialog page %d must fit in %d lines: %s" % [index + 1, MAX_LINES, dialog_path])
			return []
		pages.append({
			"speaker": speaker,
			"portrait": _load_portrait(portrait_path, str(entry.get("expression", "neutral"))),
			"text": wrapped_text,
		})
	return pages


## Replaces each {male form|female form} with the one of the chosen character.
func _apply_gender(text: String) -> String:
	var forms := RegEx.create_from_string("\\{([^{}|]*)\\|([^{}|]*)\\}")
	var group := "$2" if GameState.player_gender == GameState.GENDER_FEMALE else "$1"
	return forms.sub(text, group, true)


## Wraps at word boundaries, preserving explicit line breaks from the JSON.
func _wrap_text(text: String) -> String:
	var lines := PackedStringArray()
	var normalized_text := text.replace("\r\n", "\n").replace("\r", "\n").strip_edges()
	for paragraph in normalized_text.split("\n"):
		var remaining := paragraph.strip_edges()
		while remaining.length() > MAX_CHARACTERS_PER_LINE:
			var break_at := remaining.rfind(" ", MAX_CHARACTERS_PER_LINE)
			if break_at <= 0:
				break_at = MAX_CHARACTERS_PER_LINE
			lines.append(remaining.left(break_at))
			remaining = remaining.substr(break_at).strip_edges(true, false)
		lines.append(remaining)
	return "\n".join(lines)


func _load_portrait(portrait_path: String, expression: String) -> Texture2D:
	if portrait_path.is_empty():
		return _placeholder_portrait
	var texture: Texture2D
	if ResourceLoader.exists(portrait_path, "Texture2D"):
		texture = load(portrait_path) as Texture2D
	if texture == null:
		push_warning("Dialog portrait unavailable: %s" % portrait_path)
		return _placeholder_portrait
	# NPC portrait sheets are a row of 48 x 48 expressions, starting with neutral.
	if texture.get_height() != 48 or texture.get_width() <= 48:
		return texture
	var index := EXPRESSIONS.find(expression)
	if index < 0 or (index + 1) * 48 > texture.get_width():
		push_warning("Dialog expression unavailable: %s in %s" % [expression, portrait_path])
		index = 0
	var cell := AtlasTexture.new()
	cell.atlas = texture
	cell.region = Rect2(index * 48, 0, 48, 48)
	return cell
