extends Node2D
## Main scene of the game.
##
## For now it only confirms that the project starts. Later it will switch
## between the map (overworld) and combat (see docs/DISENO.md, section 13.3).


func _ready() -> void:
	print("Poke-Guaytambo - Godot %s" % Engine.get_version_info().string)
