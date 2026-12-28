class_name ItemData
extends Resource
## Data of one item. The .tres files go in resources/items/ and are named like their id.

## In the order of the inventory tabs.
enum Category { WEAPON, TOOL, EQUIPMENT, CONSUMABLE, MATERIAL, BLUEPRINT, QUEST }

const MAX_STACK := 99
const ICON_PATH := "res://assets/icons/icon_%s.png"

## Same as the file name.
@export var id: StringName = &""
@export var display_name: String = ""
@export_multiline var description: String = ""
@export var category: Category = Category.CONSUMABLE
## Prices in Essence Shards. Zero means that it cannot be bought or sold.
@export_range(0, 99999) var buy_price: int = 0
@export_range(0, 99999) var sell_price: int = 0

@export_group("Consumable effect")
@export_range(0, 999) var health: int = 0
@export_range(0, 999) var energy: int = 0
## 0.1 means 10 % faster.
@export_range(0.0, 1.0, 0.01) var speed_bonus: float = 0.0
@export_range(0.0, 600.0, 1.0, "suffix:s") var speed_bonus_time: float = 0.0


## Only consumables and materials stack; the rest are unique.
func get_max_stack() -> int:
	return MAX_STACK if category in [Category.CONSUMABLE, Category.MATERIAL] else 1


## Returns null while the icon has not been drawn.
func get_icon() -> Texture2D:
	var path := ICON_PATH % id
	return load(path) if ResourceLoader.exists(path) else null
