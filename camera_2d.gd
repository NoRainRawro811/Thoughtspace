extends Camera2D

var is_dragging: bool = false

var targetPosition: Vector2

@export var smoothingSpeed: float = 10.0 # Higher is snappier, lower is floatier

func _ready() -> void:
	#Makes it so that where the camera is in the editor is the default place.
	targetPosition = position

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_MIDDLE:	
		is_dragging = event.pressed
	elif event is InputEventMouseMotion and is_dragging:
		# Divide by zoom so pan speed feels 1:1 at any zoom level 		
		targetPosition -= event.relative / zoom

func _process(delta: float) -> void:
	# Should make the camera smoothly glide from one place to the target(?)
	position = position.lerp(targetPosition, 1.0 - exp(-smoothingSpeed * delta))