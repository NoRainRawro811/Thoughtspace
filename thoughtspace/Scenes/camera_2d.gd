extends Camera2D


var is_dragging: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_MIDDLE:
		is_dragging = event.pressed
	elif event is InputEventMouseMotion and is_dragging:
		# Divide by zoom so pan speed feels 1:1 at any zoom level 
		position -= event.relative / zoom
