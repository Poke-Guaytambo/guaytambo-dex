extends Node
## Item quantities by id (materials, consumables, capsules...) and quick slots.

signal inventory_changed(item_id: StringName, amount: int)
signal quick_slots_changed
## Whoever keeps the affected stat (health, energy, speed) applies the effect.
signal item_used(item: ItemData)

const ITEM_PATH := "res://resources/items/%s.tres"
const QUICK_SLOT_COUNT := 3

## Consumable id in each quick slot; empty if free.
var quick_slots: Array[StringName] = [&"", &"", &""]

var _items: Dictionary[StringName, int] = {}


## Adds items up to their maximum stack. The excess is sold at half its sell price.
## A new consumable takes the first free quick slot.
func add(item_id: StringName, amount: int = 1) -> void:
	if amount <= 0:
		return
	var item := get_item(item_id)
	var max_stack := item.get_max_stack() if item != null else ItemData.MAX_STACK
	var total := count(item_id) + amount
	var excess := maxi(total - max_stack, 0)
	_items[item_id] = total - excess
	if excess > 0 and item != null:
		Economy.add(floori(excess * item.sell_price * 0.5))
	if not quick_slots.has(item_id) and quick_slots.has(&""):
		set_quick_slot(quick_slots.find(&""), item_id)
	inventory_changed.emit(item_id, _items[item_id])


## Removes items. Returns false (and changes nothing) if there are not enough.
func remove(item_id: StringName, amount: int = 1) -> bool:
	if amount <= 0 or count(item_id) < amount:
		return false
	var left := count(item_id) - amount
	if left == 0:
		_items.erase(item_id)
		var slot := quick_slots.find(item_id)
		if slot != -1:
			quick_slots[slot] = &""
			quick_slots_changed.emit()
	else:
		_items[item_id] = left
	inventory_changed.emit(item_id, left)
	return true


func count(item_id: StringName) -> int:
	return _items.get(item_id, 0)


## Returns null if the item has no data file.
func get_item(item_id: StringName) -> ItemData:
	var path := ITEM_PATH % item_id
	return load(path) as ItemData if ResourceLoader.exists(path) else null


## Owned items of a category, sorted by name.
func get_items(category: ItemData.Category) -> Array[ItemData]:
	var items: Array[ItemData] = []
	for item_id in _items:
		var item := get_item(item_id)
		if item != null and item.category == category:
			items.append(item)
	items.sort_custom(func(a: ItemData, b: ItemData) -> bool:
		return a.display_name.naturalnocasecmp_to(b.display_name) < 0)
	return items


## Spends one consumable. Returns false if it is not a consumable or there are none.
func use(item_id: StringName) -> bool:
	var item := get_item(item_id)
	if item == null or item.category != ItemData.Category.CONSUMABLE or not remove(item_id):
		return false
	item_used.emit(item)
	return true


## Puts a consumable in a quick slot. If it was in another one, they are swapped.
func set_quick_slot(slot: int, item_id: StringName) -> bool:
	var item := get_item(item_id)
	if slot < 0 or slot >= QUICK_SLOT_COUNT or item == null \
			or item.category != ItemData.Category.CONSUMABLE:
		return false
	var previous := quick_slots.find(item_id)
	if previous != -1:
		quick_slots[previous] = quick_slots[slot]
	quick_slots[slot] = item_id
	quick_slots_changed.emit()
	return true


func use_quick_slot(slot: int) -> bool:
	return slot >= 0 and slot < QUICK_SLOT_COUNT and use(quick_slots[slot])


func reset() -> void:
	_items.clear()
	quick_slots.fill(&"")
	quick_slots_changed.emit()
