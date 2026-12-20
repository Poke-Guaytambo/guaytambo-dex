extends Node
## Item quantities by id (materials, consumables, capsules...).

signal inventory_changed(item_id: StringName, amount: int)

var _items: Dictionary[StringName, int] = {}


func add(item_id: StringName, amount: int = 1) -> void:
	if amount <= 0:
		return
	_items[item_id] = count(item_id) + amount
	inventory_changed.emit(item_id, _items[item_id])


## Removes items. Returns false (and changes nothing) if there are not enough.
func remove(item_id: StringName, amount: int = 1) -> bool:
	if amount <= 0 or count(item_id) < amount:
		return false
	var left := count(item_id) - amount
	if left == 0:
		_items.erase(item_id)
	else:
		_items[item_id] = left
	inventory_changed.emit(item_id, left)
	return true


func count(item_id: StringName) -> int:
	return _items.get(item_id, 0)


func reset() -> void:
	_items.clear()
