extends Node
## Global game state: current sector, visited sectors and player identity.

signal sector_changed(sector_id: StringName)

const GENDER_MALE := &"male"
const GENDER_FEMALE := &"female"

var current_sector: StringName = &""
var visited_sectors: Array[StringName] = []
var player_gender: StringName = GENDER_MALE
var player_name: String = ""


## Moves the player to a sector and marks it as visited.
func change_sector(sector_id: StringName) -> void:
	if sector_id == current_sector:
		return
	current_sector = sector_id
	if not visited_sectors.has(sector_id):
		visited_sectors.append(sector_id)
	sector_changed.emit(sector_id)


func has_visited(sector_id: StringName) -> bool:
	return visited_sectors.has(sector_id)


func reset() -> void:
	current_sector = &""
	visited_sectors.clear()
	player_gender = GENDER_MALE
	player_name = ""
