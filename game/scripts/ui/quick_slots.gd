class_name QuickSlots
extends HBoxContainer
## The three quick slots with their key, icon and amount. It updates itself.

const CELL_SCENE := preload("res://scenes/ui/item_cell.tscn")

var _cells: Array[ItemCell] = []


func _ready() -> void:
	for slot in Inventory.QUICK_SLOT_COUNT:
		var cell: ItemCell = CELL_SCENE.instantiate()
		add_child(cell)
		cell.set_key(str(slot + 1))
		_cells.append(cell)
	Inventory.inventory_changed.connect(_refresh.unbind(2))
	Inventory.quick_slots_changed.connect(_refresh)
	_refresh()


func _refresh() -> void:
	for slot in Inventory.QUICK_SLOT_COUNT:
		var item_id := Inventory.quick_slots[slot]
		_cells[slot].set_item(Inventory.get_item(item_id), Inventory.count(item_id))
