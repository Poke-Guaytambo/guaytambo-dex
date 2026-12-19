extends Node
## Restoration percentage (0 to 100) of each sector.

signal restoration_changed(sector_id: StringName, percent: float)

const MAX_PERCENT := 100.0

var _percents: Dictionary[StringName, float] = {}


func get_percent(sector_id: StringName) -> float:
	return _percents.get(sector_id, 0.0)


func set_percent(sector_id: StringName, percent: float) -> void:
	var value := clampf(percent, 0.0, MAX_PERCENT)
	if is_equal_approx(value, get_percent(sector_id)):
		return
	_percents[sector_id] = value
	restoration_changed.emit(sector_id, value)


func add_percent(sector_id: StringName, amount: float) -> void:
	set_percent(sector_id, get_percent(sector_id) + amount)


func is_restored(sector_id: StringName) -> bool:
	return get_percent(sector_id) >= MAX_PERCENT


func reset() -> void:
	_percents.clear()
