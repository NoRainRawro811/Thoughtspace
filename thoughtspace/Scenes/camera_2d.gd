extends Camera2D

var is_dragging: bool = false

var targetPosition: Vector2

@export var smoothingSpeed: float = 10.0 # Higher is snappier, lower is floatier

var targetZoom: Vector2
@export var zoomSpeed: float = 1.2
@export var zoomMin: float = 0.01
@export var zoomMax: float = 3.5

func _ready() -> void:
	#Makes it so that where the camera is in the editor is the default place.
	targetPosition = position
	targetZoom = zoom 

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_MIDDLE:	
			is_dragging = event.pressed
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			targetZoom *= Vector2(zoomSpeed,zoomSpeed)
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			targetZoom /= Vector2(zoomSpeed,zoomSpeed)
			
		targetZoom = targetZoom.clamp(Vector2(zoomMin,zoomMin), Vector2(zoomMax,zoomMax))
		
	elif event is InputEventMouseMotion and is_dragging:
		# Divide by zoom so pan speed feels 1:1 at any zoom level 		
		targetPosition -= event.relative / zoom

func _process(delta: float) -> void:
	var weight: float = 1.0 - exp(-smoothingSpeed * delta)
	position = position.lerp(targetPosition, weight)
	zoom = zoom.lerp(targetZoom, weight)
