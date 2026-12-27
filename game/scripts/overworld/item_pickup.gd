class_name ItemPickup
extends Area2D
## Item on the ground, picked up when the player walks over it.

@export var item: ItemData
@export_range(1, 99) var amount: int = 1

@onready var _icon: Sprite2D = $Icon


func _ready() -> void:
	var texture := item.get_icon()
	if texture != null:
		_icon.texture = texture
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Inventory.add(item.id, amount)
		queue_free()
