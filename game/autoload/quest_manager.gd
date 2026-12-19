extends Node
## Quest registry and state. Quests not started yet are PENDIENTE.

signal quest_changed(quest_id: StringName, state: State)

## State values stay in Spanish, as fixed by the design.
enum State { PENDIENTE, EN_CURSO, COMPLETADA }

var _states: Dictionary[StringName, State] = {}


func get_state(quest_id: StringName) -> State:
	return _states.get(quest_id, State.PENDIENTE)


## Starts a pending quest. Returns false if it was already started.
func start(quest_id: StringName) -> bool:
	if get_state(quest_id) != State.PENDIENTE:
		return false
	_set_state(quest_id, State.EN_CURSO)
	return true


## Completes a quest in progress. Returns false if it was not in progress.
func complete(quest_id: StringName) -> bool:
	if get_state(quest_id) != State.EN_CURSO:
		return false
	_set_state(quest_id, State.COMPLETADA)
	return true


func reset() -> void:
	_states.clear()


func _set_state(quest_id: StringName, state: State) -> void:
	_states[quest_id] = state
	quest_changed.emit(quest_id, state)
