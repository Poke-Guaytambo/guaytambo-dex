extends CanvasLayer
## Player level, experience and stats (docs/DISENO.md, section 8.5).
## Also shows the level up notice.

signal xp_changed(xp: int)
signal leveled_up(level: int)

const MAX_LEVEL := 10
const NOTICE_TIME := 2.0

var level: int = 1
## Progress towards the next level.
var xp: int = 0

var _notice := Label.new()
var _notice_timer := Timer.new()


func _ready() -> void:
	layer = 10
	_notice.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	_notice.offset_top = 40.0
	_notice.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_notice.add_theme_font_size_override(&"font_size", 12)
	_notice.add_theme_constant_override(&"outline_size", 4)
	_notice.add_theme_color_override(&"font_outline_color", Color.BLACK)
	_notice.hide()
	_notice_timer.one_shot = true
	_notice_timer.wait_time = NOTICE_TIME
	_notice_timer.timeout.connect(_notice.hide)
	add_child(_notice)
	add_child(_notice_timer)


## Adds experience, leveling up as many times as it allows. Nothing is kept at the cap.
func add_xp(amount: int) -> void:
	if amount <= 0 or level >= MAX_LEVEL:
		return
	var previous := level
	xp += amount
	while level < MAX_LEVEL and xp >= xp_to_next_level():
		xp -= xp_to_next_level()
		level += 1
	if level == MAX_LEVEL:
		xp = 0
	xp_changed.emit(xp)
	if level != previous:
		_notice.text = "¡Subiste al nivel %d!" % level
		_notice.show()
		_notice_timer.start()
		leveled_up.emit(level)


func xp_to_next_level() -> int:
	return 50 + 25 * (level - 1)


func max_health() -> int:
	return 100 + 12 * (level - 1)


func max_energy() -> int:
	return 50 + 4 * (level - 1)


func power() -> int:
	return 10 + 2 * (level - 1)


func defense() -> float:
	return 5.0 + 1.5 * (level - 1)


func purification() -> int:
	return 5 + (level - 1)


func reset() -> void:
	level = 1
	xp = 0
	_notice.hide()
	xp_changed.emit(xp)
