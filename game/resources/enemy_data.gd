class_name EnemyData
extends Resource
## Shared data for real-time and turn-based enemies. The .tres files go in resources/enemies/.

## Same as the file name.
@export var id: StringName = &""
@export var display_name: String = ""
@export_range(1, 999, 1, "or_greater") var max_hp: int = 100
@export_range(0, 999, 1, "or_greater") var damage: int = 0
@export_range(0, 999, 1, "or_greater") var defense: int = 0
## Movement speed in pixels per second. Zero is used for enemies that do not move.
@export_range(0.0, 1000.0, 1.0, "or_greater") var speed: float = 0.0
@export_range(0, 99999, 1, "or_greater") var xp: int = 0
## Inclusive range of Essence Shards awarded when defeating this enemy.
@export_range(0, 99999) var shards_min: int = 0
@export_range(0, 99999) var shards_max: int = 0
@export var moves: Array[MoveData] = []
