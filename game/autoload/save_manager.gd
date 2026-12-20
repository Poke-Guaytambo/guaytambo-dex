extends Node
## Save slots. Empty for now; the save issue implements them (RF10.2).

const SLOT_COUNT := 3


## Not implemented yet: always returns false.
func save(slot: int) -> bool:
	if not is_valid_slot(slot):
		return false
	return false


## Not implemented yet: always returns false.
func load(slot: int) -> bool:
	if not is_valid_slot(slot):
		return false
	return false


func is_valid_slot(slot: int) -> bool:
	return slot >= 0 and slot < SLOT_COUNT
