extends Control
## Calls every autoload method and checks the results and signals (issue #2).

var _lines: PackedStringArray = []
var _errors := 0
var _signals: Array[String] = []

@onready var _output: Label = %Output


func _ready() -> void:
	_connect_signals()
	_test_game_state()
	_test_quest_manager()
	_test_inventory()
	_test_items()
	_test_economy()
	_test_restoration()
	_test_save_manager()
	_reset_all()

	_log("")
	_log("RESULT: %s (%d errors)" % ["OK" if _errors == 0 else "FAIL", _errors])
	_output.text = "\n".join(_lines)


func _connect_signals() -> void:
	GameState.sector_changed.connect(func(id: StringName) -> void:
		_signals.append("sector_changed(%s)" % id))
	QuestManager.quest_changed.connect(func(id: StringName, state: int) -> void:
		_signals.append("quest_changed(%s, %s)" % [id, QuestManager.State.keys()[state]]))
	Inventory.inventory_changed.connect(func(id: StringName, amount: int) -> void:
		_signals.append("inventory_changed(%s, %d)" % [id, amount]))
	Economy.shards_changed.connect(func(shards: int) -> void:
		_signals.append("shards_changed(%d)" % shards))
	Restoration.restoration_changed.connect(func(id: StringName, percent: float) -> void:
		_signals.append("restoration_changed(%s, %.1f)" % [id, percent]))


func _test_game_state() -> void:
	_section("GameState")
	GameState.player_name = "Kerly"
	GameState.player_gender = GameState.GENDER_FEMALE
	GameState.change_sector(&"cevallos")
	GameState.change_sector(&"cevallos")
	GameState.change_sector(&"parque_cevallos")
	_check("current sector", GameState.current_sector, &"parque_cevallos")
	_check("visited sectors", GameState.visited_sectors.size(), 2)
	_check("has visited cevallos", GameState.has_visited(&"cevallos"), true)
	_check_signals(["sector_changed(cevallos)", "sector_changed(parque_cevallos)"])


func _test_quest_manager() -> void:
	_section("QuestManager")
	var quest := &"a_broom_to_start"
	_check("initial state", _state_name(QuestManager.get_state(quest)), "PENDING")
	_check("complete before start", QuestManager.complete(quest), false)
	_check("start", QuestManager.start(quest), true)
	_check("start twice", QuestManager.start(quest), false)
	_check("complete", QuestManager.complete(quest), true)
	_check("final state", _state_name(QuestManager.get_state(quest)), "COMPLETED")
	_check_signals([
		"quest_changed(a_broom_to_start, IN_PROGRESS)",
		"quest_changed(a_broom_to_start, COMPLETED)",
	])


func _test_inventory() -> void:
	_section("Inventory")
	Inventory.add(&"paper_pulp", 3)
	Inventory.add(&"paper_pulp")
	_check("count after add", Inventory.count(&"paper_pulp"), 4)
	_check("remove too many", Inventory.remove(&"paper_pulp", 10), false)
	_check("remove", Inventory.remove(&"paper_pulp", 4), true)
	_check("count after remove", Inventory.count(&"paper_pulp"), 0)
	_check("count unknown item", Inventory.count(&"glass"), 0)
	_check_signals([
		"inventory_changed(paper_pulp, 3)",
		"inventory_changed(paper_pulp, 4)",
		"inventory_changed(paper_pulp, 0)",
	])


func _test_items() -> void:
	_section("Items")
	Inventory.add(&"guaytambo_ripe", 98)
	Inventory.add(&"guaytambo_ripe", 4)
	_check("stack limit", Inventory.count(&"guaytambo_ripe"), 99)
	_check("excess sold at 50 %", Economy.shards, 30)
	Inventory.add(&"fun_drink")
	Inventory.add(&"guaytambo_fresh")
	var names: Array[String] = []
	for item in Inventory.get_items(ItemData.Category.CONSUMABLE):
		names.append(item.display_name)
	_check("sorted by name", ", ".join(names), "Bebida divertida, Guaytambo fresco, Guaytambo maduro")
	_check("other categories are empty", Inventory.get_items(ItemData.Category.WEAPON).size(), 0)
	_check("new items fill the quick slots", ", ".join(Inventory.quick_slots), "guaytambo_ripe, fun_drink, guaytambo_fresh")
	_check("move to another slot", Inventory.set_quick_slot(2, &"fun_drink"), true)
	_check("slots are swapped", ", ".join(Inventory.quick_slots), "guaytambo_ripe, guaytambo_fresh, fun_drink")
	_check("unknown item in slot", Inventory.set_quick_slot(1, &"unknown"), false)
	_check("use quick slot", Inventory.use_quick_slot(2), true)
	_check("use with none left", Inventory.use_quick_slot(2), false)
	_check("empty stack frees its slot", Inventory.quick_slots[2], &"")
	Inventory.reset()
	_check("use empty slot", Inventory.use_quick_slot(0), false)
	Economy.reset()


func _test_economy() -> void:
	_section("Economy")
	Economy.add(50)
	_check("shards after add", Economy.shards, 50)
	_check("spend too many", Economy.spend(80), false)
	_check("spend", Economy.spend(30), true)
	Economy.add(200000)
	_check("capped at max", Economy.shards, Economy.MAX_SHARDS)
	_check_signals(["shards_changed(50)", "shards_changed(20)", "shards_changed(99999)"])


func _test_restoration() -> void:
	_section("Restoration")
	_check("initial percent", Restoration.get_percent(&"cevallos"), 0.0)
	Restoration.add_percent(&"cevallos", 40.0)
	Restoration.add_percent(&"cevallos", 80.0)
	_check("capped at 100", Restoration.get_percent(&"cevallos"), 100.0)
	_check("is restored", Restoration.is_restored(&"cevallos"), true)
	_check_signals(["restoration_changed(cevallos, 40.0)", "restoration_changed(cevallos, 100.0)"])


func _test_save_manager() -> void:
	_section("SaveManager")
	_check("slot count", SaveManager.SLOT_COUNT, 3)
	_check("valid slot", SaveManager.is_valid_slot(0), true)
	_check("invalid slot", SaveManager.is_valid_slot(3), false)
	_check("save (not implemented)", SaveManager.save(0), false)
	_check("load (not implemented)", SaveManager.load(0), false)


## Leaves the autoloads clean so other scenes start from zero.
func _reset_all() -> void:
	GameState.reset()
	QuestManager.reset()
	Inventory.reset()
	Economy.reset()
	Restoration.reset()


func _state_name(state: int) -> String:
	return QuestManager.State.keys()[state]


func _section(title: String) -> void:
	_log("")
	_log("== %s ==" % title)
	_signals.clear()


func _check(label: String, actual: Variant, expected: Variant) -> void:
	if actual == expected:
		_log("ok    %s: %s" % [label, actual])
	else:
		_fail("%s: got %s, expected %s" % [label, actual, expected])


func _check_signals(expected: Array[String]) -> void:
	_check("signals", ", ".join(_signals), ", ".join(expected))


func _log(text: String) -> void:
	print(text)
	_lines.append(text)


func _fail(text: String) -> void:
	_errors += 1
	_log("ERROR %s" % text)
