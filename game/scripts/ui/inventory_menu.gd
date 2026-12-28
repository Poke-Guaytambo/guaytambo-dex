class_name InventoryMenu
extends CanvasLayer
## Inventory screen with one tab per item category. It pauses the game while open.
## The quick slots bar is always on screen.
##
## The cursor moves over the items; going up from the first row reaches the tabs.
## `interact` uses the selected item. The quick keys use a consumable during the
## game and assign the selected one in the menu.

## In the order of ItemData.Category.
const TAB_NAMES: Array[String] = [
	"Armas", "Herramientas", "Equipamiento", "Consumibles", "Materiales", "Planos", "Misión",
]
const QUICK_ACTIONS: Array[StringName] = [&"quick_1", &"quick_2", &"quick_3"]
const CELL_SCENE := preload("res://scenes/ui/item_cell.tscn")
const COLUMNS := 7
const MIN_CELLS := 35
## Below the dialog box while playing and above the menu while it is open.
const HUD_LAYER := 1
const HUD_LAYER_IN_MENU := 4

@export var tab_style: StyleBox
@export var current_tab_style: StyleBox
@export var focused_tab_style: StyleBox

var _tab := ItemData.Category.CONSUMABLE
var _selected := 0
var _tabs_focused := false
var _items: Array[ItemData] = []

@onready var _tabs: HBoxContainer = %Tabs
@onready var _shards: Label = %Shards
@onready var _scroll: ScrollContainer = %Scroll
@onready var _grid: GridContainer = %Grid
@onready var _details: Control = %Details
@onready var _icon: TextureRect = %Icon
@onready var _item_name: Label = %ItemName
@onready var _description: Label = %Description
@onready var _use_hint: Control = %UseHint
@onready var _hud: CanvasLayer = %Hud
@onready var _message: Label = %Message
@onready var _message_timer: Timer = %MessageTimer
@onready var _placeholder: Texture2D = _icon.texture


func _ready() -> void:
	hide()
	set_process(false)
	_grid.columns = COLUMNS
	for tab_name in TAB_NAMES:
		var label := Label.new()
		label.text = tab_name
		_tabs.add_child(label)
	Inventory.item_used.connect(_on_item_used)
	_message_timer.timeout.connect(_message.hide)


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


## Movement is polled because a stick sends many events for a single push.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed(&"move_left"):
		_move_horizontally(-1)
	elif Input.is_action_just_pressed(&"move_right"):
		_move_horizontally(1)
	elif Input.is_action_just_pressed(&"move_up"):
		_move_up()
	elif Input.is_action_just_pressed(&"move_down"):
		_move_down()


func _unhandled_input(event: InputEvent) -> void:
	if visible:
		if event.is_action_pressed(&"inventory") or event.is_action_pressed(&"cancel"):
			close()
		elif event.is_action_pressed(&"interact"):
			if not _tabs_focused and Inventory.use(_items[_selected].id):
				_refresh()
		elif not _handle_quick_keys(event):
			return
	# Another system (such as the pause menu) may have paused the game.
	elif get_tree().paused:
		return
	elif event.is_action_pressed(&"inventory"):
		open()
	elif not _handle_quick_keys(event):
		return
	get_viewport().set_input_as_handled()


func open() -> void:
	get_tree().paused = true
	_hud.layer = HUD_LAYER_IN_MENU
	_tabs_focused = false
	show()
	set_process(true)
	_refresh()


func close() -> void:
	hide()
	_hud.layer = HUD_LAYER
	set_process(false)
	get_tree().paused = false


func _handle_quick_keys(event: InputEvent) -> bool:
	for slot in QUICK_ACTIONS.size():
		if event.is_action_pressed(QUICK_ACTIONS[slot]):
			if not visible:
				Inventory.use_quick_slot(slot)
			elif not _tabs_focused:
				Inventory.set_quick_slot(slot, _items[_selected].id)
			return true
	return false


func _move_horizontally(step: int) -> void:
	if _tabs_focused:
		_tab = wrapi(_tab + step, 0, TAB_NAMES.size()) as ItemData.Category
		_selected = 0
		_refresh()
	else:
		_selected = clampi(_selected + step, 0, _items.size() - 1)
		_update_selection()


func _move_up() -> void:
	if _selected >= COLUMNS:
		_selected -= COLUMNS
	else:
		_tabs_focused = true
	_update_selection()


func _move_down() -> void:
	if _items.is_empty():
		return
	if _tabs_focused:
		_tabs_focused = false
	elif floori(_selected / float(COLUMNS)) < floori((_items.size() - 1) / float(COLUMNS)):
		_selected = mini(_selected + COLUMNS, _items.size() - 1)
	_update_selection()


func _refresh() -> void:
	_items = Inventory.get_items(_tab)
	_selected = clampi(_selected, 0, maxi(_items.size() - 1, 0))
	_shards.text = "%d esquirlas" % Economy.shards
	_update_cells()
	_update_selection()


## Fills the grid, with empty cells up to complete the last row.
func _update_cells() -> void:
	var cell_count := maxi(MIN_CELLS, ceili(_items.size() / float(COLUMNS)) * COLUMNS)
	while _grid.get_child_count() < cell_count:
		_grid.add_child(CELL_SCENE.instantiate())
	for index in _grid.get_child_count():
		var cell: ItemCell = _grid.get_child(index)
		var item: ItemData = _items[index] if index < _items.size() else null
		cell.visible = index < cell_count
		cell.set_item(item, Inventory.count(item.id) if item != null else 0)


func _update_selection() -> void:
	if _items.is_empty():
		_tabs_focused = true
	for index in _tabs.get_child_count():
		var style := tab_style
		if index == _tab:
			style = focused_tab_style if _tabs_focused else current_tab_style
		_tabs.get_child(index).add_theme_stylebox_override(&"normal", style)
	for index in _grid.get_child_count():
		var cell: ItemCell = _grid.get_child(index)
		cell.set_selected(index == _selected and not _tabs_focused)

	_details.visible = not _tabs_focused
	_use_hint.visible = not _tabs_focused and _tab == ItemData.Category.CONSUMABLE
	if _tabs_focused:
		return
	var item := _items[_selected]
	var texture := item.get_icon()
	_icon.texture = texture if texture != null else _placeholder
	_item_name.text = item.display_name
	_description.text = item.description
	_scroll.ensure_control_visible(_grid.get_child(_selected))


func _on_item_used(item: ItemData) -> void:
	var effects := PackedStringArray()
	if item.health > 0:
		effects.append("+%d vida" % item.health)
	if item.energy > 0:
		effects.append("+%d energía" % item.energy)
	if item.speed_bonus > 0.0:
		effects.append("+%.0f %% velocidad" % (item.speed_bonus * 100.0))
	_message.text = "   ".join(effects)
	_message.show()
	_message_timer.start()
