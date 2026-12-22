extends StaticBody2D
## Training dummy: shows the damage it receives and hits the player every 2 s
## (after a 0.4 s warning) when close, to try the defense and the knockback.

const ATTACK_INTERVAL := 2.0
const WARNING_TIME := 0.4
const ATTACK_RANGE := 40.0
const ATTACK_DAMAGE := 10.0
const HIT_STOP_TIME := 0.05
const FLASH_TIME := 0.1
const BODY_COLOR := Color(0.6, 0.4, 0.2)

@export var player: Player

var last_damage := 0.0
var total_damage := 0.0

var _time := 0.0
var _body := ColorRect.new()
var _label := Label.new()


func _ready() -> void:
	var shape := CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(16, 16)
	shape.position = Vector2(0, -8)
	_body.position = Vector2(-8, -24)
	_body.size = Vector2(16, 24)
	_body.color = BODY_COLOR
	_label.position = Vector2(-40, -60)
	_label.add_theme_font_size_override(&"font_size", 10)
	for child: Node in [shape, _body, _label]:
		add_child(child)
	player.damaged.connect(func(amount: float) -> void: _label.text = "Jugador: -%.1f" % amount)


func _physics_process(delta: float) -> void:
	_time += delta
	_body.modulate = Color.RED if _time > ATTACK_INTERVAL - WARNING_TIME else Color.WHITE
	if _time < ATTACK_INTERVAL:
		return
	_time = 0.0
	if global_position.distance_to(player.global_position) <= ATTACK_RANGE:
		player.take_damage(ATTACK_DAMAGE, global_position)


func take_hit(damage: float, push: Vector2) -> void:
	last_damage = damage
	total_damage += damage
	move_and_collide(push)
	_label.text = "-%.1f (total %.1f)" % [damage, total_damage]
	_react_to_hit()


## shortcut: placeholder hit feedback, move it to the enemy base of issue #43.
func _react_to_hit() -> void:
	_body.color = Color.WHITE
	get_tree().paused = true
	await get_tree().create_timer(HIT_STOP_TIME).timeout
	get_tree().paused = false
	await get_tree().create_timer(FLASH_TIME - HIT_STOP_TIME).timeout
	_body.color = BODY_COLOR
