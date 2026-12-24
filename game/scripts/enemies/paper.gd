extends EnemyBase
## Locks its aim during the warning, then charges along that line.

const RESIDUE := preload("res://scenes/overworld/paper_residue.tscn")
const CHARGE_DISTANCE := 48.0
const CHARGE_SPEED := 240.0

var _charge_direction := Vector2.ZERO
var _charge_left := 0.0
var _player_hit := false

@onready var _body_shape: CollisionShape2D = $CollisionShape2D
@onready var _charge_cast: ShapeCast2D = $ChargeCast


func _ready() -> void:
	super()
	_charge_cast.shape = _body_shape.shape
	_charge_cast.position = _body_shape.position


func _can_attack() -> bool:
	return global_position.distance_to(player.global_position) <= CHARGE_DISTANCE


func _aim_attack() -> void:
	_charge_direction = global_position.direction_to(player.global_position)
	if _charge_direction.is_zero_approx():
		_charge_direction = Vector2.RIGHT
	_charge_left = CHARGE_DISTANCE
	_player_hit = false


func _perform_attack(delta: float) -> bool:
	var start := global_position
	var distance := minf(CHARGE_SPEED * delta, _charge_left)
	var collision := move_and_collide(_charge_direction * distance)
	_charge_left -= distance

	if not _player_hit:
		# Sweep only the distance actually traveled before hitting any wall.
		_charge_cast.target_position = to_local(start)
		_charge_cast.force_shapecast_update()
		for index in _charge_cast.get_collision_count():
			if _charge_cast.get_collider(index) == player:
				_player_hit = true
				player.take_damage(data.damage, start)
				break

	return collision != null or is_zero_approx(_charge_left)


func _drop_residue(_enemy_data: EnemyData, defeat_position: Vector2) -> void:
	var residue := RESIDUE.instantiate() as Node2D
	get_parent().add_child(residue)
	residue.global_position = defeat_position
