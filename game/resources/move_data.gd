class_name MoveData
extends Resource
## Data of a move. The .tres files go in resources/moves/.

## Same as the file name.
@export var id: StringName = &""
@export var display_name: String = ""
@export var type: TypeChart.MoveType = TypeChart.MoveType.POLLUTION
@export_range(1, 100) var power: int = 10
## Hit chance in %.
@export_range(1, 100) var accuracy: int = 100
@export_multiline var description: String = ""
## {user} is replaced with the attacker's name.
@export var use_message: String = ""
