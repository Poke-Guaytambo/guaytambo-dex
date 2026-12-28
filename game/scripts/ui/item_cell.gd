class_name ItemCell
extends Panel
## 24x24 cell with the 16x16 icon of an item, its amount and an optional key.

@export var normal_style: StyleBox
@export var selected_style: StyleBox

@onready var _icon: TextureRect = $Icon
@onready var _amount: Label = $Amount
@onready var _key: Label = $Key
@onready var _placeholder: Texture2D = _icon.texture


## Pass null to leave the cell empty.
func set_item(item: ItemData, amount: int = 0) -> void:
	_icon.visible = item != null
	_icon.modulate.a = 1.0 if amount > 0 else 0.4
	_amount.text = str(amount) if item != null and item.get_max_stack() > 1 else ""
	if item != null:
		var texture := item.get_icon()
		_icon.texture = texture if texture != null else _placeholder


func set_key(text: String) -> void:
	_key.text = text


func set_selected(value: bool) -> void:
	add_theme_stylebox_override(&"panel", selected_style if value else normal_style)
