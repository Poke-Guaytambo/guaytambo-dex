class_name CreatureData
extends Resource
## Data of a creature. The .tres files go in resources/creatures/.

## Same as the file name.
@export var id: StringName = &""
@export var display_name: String = ""
@export var sprite: Texture2D
@export_range(1, 999) var max_hp: int = 100
@export var type: TypeChart.CreatureType = TypeChart.CreatureType.PLASTIC
@export var moves: Array[MoveData] = []
@export_range(1, 4) var zone: int = 1
## The boss is the target of the zone's quest.
@export var is_boss: bool = false
