class_name Interactable
extends StaticBody2D
## Base class for objects that can be activated from the player's front.
##
## Subclasses override `interact(player)` to open a dialog, inspect an object,
## start a quest, or perform any other overworld action.


## Called by Player when this object is directly in front of the player.
func interact(_player: Player) -> void:
	pass
