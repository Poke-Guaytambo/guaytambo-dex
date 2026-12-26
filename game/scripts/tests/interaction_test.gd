extends Interactable
## Simple interactable used by the interaction test scene.

var interaction_count := 0
var last_player: Player

@export var label_text := "Objeto interactuado"

var _label := Label.new()


func _ready() -> void:
	collision_layer = 4
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(16, 16)
	shape.shape = rectangle
	shape.position = Vector2(0, -4)
	add_child(shape)

	var body := ColorRect.new()
	body.position = Vector2(-8, -24)
	body.size = Vector2(16, 24)
	body.color = Color("c58b4b")
	add_child(body)

	_label.position = Vector2(-52, -48)
	_label.text = label_text
	_label.visible = false
	add_child(_label)


func interact(player: Player) -> void:
	interaction_count += 1
	last_player = player
	_label.visible = true
	print("INTERACT: %s (count %d)" % [label_text, interaction_count])
