class_name PlayerCamera
extends Camera2D
## Pixel-perfect camera that follows the player within the active sector.
##
## Sector scenes must call `set_limits()` with their world-space rectangle in
## pixels. Keeping this contract independent from TileMapLayer allows the same
## camera to be used by outdoor maps and interiors.


## Updates the four camera limits from a world-space rectangle in pixels.
func set_limits(rect: Rect2) -> void:
	if rect.size.x <= 0.0 or rect.size.y <= 0.0:
		push_error("PlayerCamera.set_limits() requires a rectangle with a positive size.")
		return

	limit_left = floori(rect.position.x)
	limit_top = floori(rect.position.y)
	limit_right = ceili(rect.end.x)
	limit_bottom = ceili(rect.end.y)
	limit_enabled = true
