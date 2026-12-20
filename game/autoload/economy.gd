extends Node
## Shards, the game currency (0 to MAX_SHARDS).

signal shards_changed(shards: int)

const MAX_SHARDS := 99999

var shards: int = 0


## Adds shards up to MAX_SHARDS.
func add(amount: int) -> void:
	if amount <= 0:
		return
	_set_shards(mini(shards + amount, MAX_SHARDS))


## Spends shards. Returns false (and changes nothing) if there are not enough.
func spend(amount: int) -> bool:
	if amount <= 0 or amount > shards:
		return false
	_set_shards(shards - amount)
	return true


func reset() -> void:
	_set_shards(0)


func _set_shards(value: int) -> void:
	if value == shards:
		return
	shards = value
	shards_changed.emit(shards)
