extends Node
## Quest registry and state. Quests not started yet are PENDING.

signal quest_changed(quest_id: StringName, state: State)

enum State { PENDING, IN_PROGRESS, COMPLETED }

var _states: Dictionary[StringName, State] = {}


func get_state(quest_id: StringName) -> State:
	return _states.get(quest_id, State.PENDING)


## Starts a pending quest. Returns false if it was already started.
func start(quest_id: StringName) -> bool:
	if get_state(quest_id) != State.PENDING:
		return false
	_set_state(quest_id, State.IN_PROGRESS)
	return true


## Completes a quest in progress. Returns false if it was not in progress.
func complete(quest_id: StringName) -> bool:
	if get_state(quest_id) != State.IN_PROGRESS:
		return false
	_set_state(quest_id, State.COMPLETED)
	return true


func reset() -> void:
	_states.clear()


func _set_state(quest_id: StringName, state: State) -> void:
	_states[quest_id] = state
	quest_changed.emit(quest_id, state)
