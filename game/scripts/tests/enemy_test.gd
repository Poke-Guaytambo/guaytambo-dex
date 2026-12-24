extends Node2D
## Playable arena for checking Paper with the normal player controls.

const STATE_LABELS := {
	EnemyBase.State.PATROL: "Patrulla",
	EnemyBase.State.ALERT: "Alerta",
	EnemyBase.State.CHASE: "Persecución",
	EnemyBase.State.ATTACK: "Ataque",
	EnemyBase.State.STUNNED: "Aturdido",
}

var _last_damage := 0.0
var _total_damage := 0.0

@onready var _enemy: EnemyBase = $Paper
@onready var _player: Player = $Player
@onready var _camera: PlayerCamera = $Player/Camera2D
@onready var _status: Label = $Hud/Panel/Status


func _ready() -> void:
	_camera.set_limits(Rect2(0, 0, 480, 270))
	_player.damaged.connect(_record_damage)


func _process(_delta: float) -> void:
	var enemy_status := "Volante Rabioso derrotado. Quedó un residuo."
	if is_instance_valid(_enemy):
		enemy_status = "%s · Vida: %.0f/%.0f · %s · %.0f px" % [
			_enemy.data.display_name, _enemy.health, _enemy.data.max_hp,
			STATE_LABELS[_enemy.state], _player.position.distance_to(_enemy.position),
		]
	_status.text = "%s\nÚltimo golpe recibido: %.0f · Daño total: %.0f" % [
		enemy_status, _last_damage, _total_damage,
	]


func _record_damage(amount: float) -> void:
	_last_damage = amount
	_total_damage += amount
