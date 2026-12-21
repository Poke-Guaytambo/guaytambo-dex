extends Node2D
## Main scene of the game.
##
## For now it loads the test map with the player so the game can be walked
## (and exported to the web). Later it will switch between the map (overworld)
## and combat (see docs/DISENO.md, section 13.3).


func _ready() -> void:
	# The camera must not show anything outside the 480x270 test map.
	$Player/Camera2D.set_limits(Rect2(0, 0, 480, 270))
	print("Poke-Guaytambo - Godot %s" % Engine.get_version_info().string)
