# This script makes a smooth click-and-drag panning camera in Godot, so when ---
# --- you hold down the middle mouse button and move the mouse, the camera ---
# --- glides smoothly to the new spot instead of snapping rigidly.

extends Camera2D
# ^^^
# This tells Godot that I'm building off of an existing type of node, which is 
# also referred to as 'inheritance'. 
# It gives my script (code stuff) access to all the built in features that are
# part of the existing node.


var is_dragging: bool = false
#<!-- var -->
# 'var' tells Godot what I'm making is a variable called 'is_dragging'.

#<!-- is_dragging -->
# 'is_dragging' as a variable that is, by default assigned the value 'false'.

#<!-- : bool --> / <!--  = false -->
# This is done by making it a bool(boolean), which is a true or false statement.
# Note: Booleans and things like them are called 'type hints'.

# 
# 'is_dragging' is a name of a variable, meaning the name used could ---
# --- theoretically be anything. Acts as a switch/lever-type thing to track ---
# --- something, NOTE: it does not do this until after an action was assigned to it.

var targetPosition: Vector2
#<!-- var -->
# 'var' (refer to Line 15)

#<!-- targetPosition -->
# targetPosition is the variable name. The idea is that instead of moving ---
# --- the camera instantly, I move this invisible 'destination' point, ---
# --- and the vamera chases it.

#<!-- : Vector2 -->
# Vector2 is a type hint saying that this variable holds a Vector2 ---
# --- which is a pair of (x,y) coordinates on a flat 2D plane.
# Because I didn't put '= [COORDINATES]' after it, Godot automatically --- 
# --- defaults it to (0,0)

@export var smoothingSpeed: float = 10.0 # Higher is snappier, lower is floatier
#<!-- @export -->
# @export is an annotation which exposes the following code in Godot's ---
# --- Inpector panel (located on the right side of the editor). 
# Allowing me to tweak/change the speed of the camera's movement with a ---
# --- number box without needing to open the code.

#<!-- var smoothingSpeed -->
# Declares a variabel to control how fast the camera catches up to ---
# --- targetPosition. (Another variable)

#<!-- : float -->
# A type hint for a floating-point number, which is a number with a decimal ---
# --- of up to an infinite amount of decimal places.

#<!-- = 10.0 -->
# Sets the default speed to 10.0.

#<!-- # Higher is snappier... -->
# Anything after '#' is a comment, which is ignored entirely by the computer ---
# --- purely for human notes. 

func _ready() -> void:
	#<!-- func -->
	# func is short for function, and like 'def' in python defines a reusable ---
	# --- code block of instructions.
	
	#<!-- _ready() -->
	# A special built-in Godot function. Godot automatically runs this once the ---
	# --- exact moment the Camera2D node (and all of its children(nodes under ---
	# --- the node)) finishes loading into the game scene. 
	# The parentheses '()' hold incoming data because _ready takes none on its own. 
	
	#<!-- -> void -->
	# A return-type hint. 'void' means this function just does a job and does ---
	# --- **not** hand back an answer or value when it finishes.
	
	#<!-- : -->
	# Signals the start of the indented block of code belonging to this function.

	#Makes it so that where the camera is in the editor is the default place.
	#^^^ COMMENT NOT READ BY CODE!!! 
	
	targetPosition = position
	#<!-- targetPosition -->
	# The destination variable I declared on Line 29.
	
	#<!-- = -->
	# The assignment operator. It copies the value on the right into the variable ---
	# --- into the variable on the left.
	
	#<!-- position -->
	# A built-in Vector2 property inherited from Camera2D (via Node2D) ---
	# --- representing where the camera currently sits in the game world.
	
	#CONNECTION: if I skipped this line, targetPosition would stay at its default ---
	# --- (0,0). The moment the game started, the camera would violently fly ---
	# --- across the map to (0,0) instead of staying where I placed in the editor.




func _unhandled_input(event: InputEvent) -> void:
	#<!-- func _unhandled_Input(...) -->
	# Another built-in Godot function that fires every time the player ---
	# --- presses a key, moves the mouse, or clickes a button___ PROVIDED ---
	# --- a UI element (like a menu button) didn't already intercept (or --- 
	# --- handle) that click first. 
	# This prevents you from accidentally dragging the map while clicking a ---
	# --- UI button. 
	
	#<!-- event: InputEvent -->
	# A parameter variable named 'event' that Godot fills with details about ---
	# --- whatever just happened. 
	# (e.g., "Left mouse clicked at X:400,Y:200").
	# InputEvent is a base type for all player inputs. 
	
	#<!-- -> void -->
	# Returns nothing and opens the function block.
	
	
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_MIDDLE:
	#<!-- if -->
	# Checks if a condition is true before running the indented line below it.
	
	#<!-- event is InputEventMouseButton -->
	# The 'is' keyword checks the *type* of data. 
	# Since 'event' could be a keyboard press or joystick tilkt, this filters ---
	# --- out everything except mouse clicks/releases.
	
	#<!-- and -->
	# ^^^ is a logical operator requiring BOTH the left and right sides ---
	# --- to be true. 
	
	#<!-- event.button_index -->
	# The dot '.' reaches inside the 'event' object to read its --- 
	# --- 'button_index' property (which tells you WHICH mouse button was ---
	# --- touched).
	
	#<!-- == -->
	# A comparison check ("is equal to?"). 
	# Note: Single '=' sets a value. Double '==' compares to values.
	
	#<!-- MOUSE_BUTTON_MIDDLE -->
	# Another built-in Godot constant (a pre-named number) representing the ---
	# --- middle mouse wheel click. 
	
		is_dragging = event.pressed
		#<!-- is_dragging -->
		# Reads the '.pressed' property inside 'event'.
		# When you push the middle mouse button DOWN, 'event.pressed' is --- 
		# --- 'true' (turning dragging ON). 
		# When you LET GO of the button, _unhandled_input fires again with ---
		# --- 'event.pressed' as 'false' (turning dragging OFF)
		
	elif event is InputEventMouseMotion and is_dragging:
		#<!-- elif -->
		# short for "else if". If Line 126 was false ---
		# --- (ergo it wasn't a middle click), Godot checks this backup ---
		# --- condition instead. 
		
		#<!-- event is InputEventMouseMotion -->
		# Checks if the input event was the mouse physically sliding across ---
		# --- the desk/pad.
		
		#<!-- and is_dragging -->
		# Checks if my bool switch from line 13 is currently 'true'. 
		# (In 'if' statments, writing 'is_dragging' is shorthand for ---
		# --- 'is_dragging == true').
		# Together, this makes it so moving the mouse only pans the camera ---
		# --- while the middle mouse button is held down.
		
		# Divide by zoom so pan speed feels 1:1 at any zoom level 
		# ^^^ COMMENT NOT READ BY CODE!!! 
		
		targetPosition -= event.relative / zoom
		#<!-- targetPosition -->
		# My camera's destination coordinates.
		
		#<!-- -= -->
		# 'Subtract-and-assgn'.
		# It takes targetPosition and subtracts the right side from it, ---
		# --- and saves the new coordinates back into targetPosition.
		# NOTE:
		# += would make it move less like a pull and more like a push.
		
		#<!-- event.relative -->
		# A Vector2 measuring how many pixels the mouse moved since the ---
		# --- last frame. (e.g., (5,2) means 5 pixels right, 2 pixels up.
		#<!-- / -->
		# Division operator that does division (GASP, REALLY???)
		
		#<!-- zoom -->
		# A Vector2 property of Camera2D (e.g., (1,1) is normal, (2,2) is ---
		# --- zoomed 2x, (0.5,0.5) is zoomed out).
		
		#CONNECTION: When zoomed in 2x, 'event.relative / zoom' cuts the --- 
		# --- mouse movement in half. 
		# Without dividing by zoom, dragging while zoomed in would feel ---
		# --- hyper sensitive and fling the camera all over. 

func _process(delta: float) -> void:
	#<!-- func _process(...) -->
	# A built-in Godot function that runs **every single frame**.
	# EX: 60 times per second at 60fps.
	
	#<!-- delta: float -->
	# The percise fraction of a second that passed since the last frame. 
	# Using 'delta' guarentees the camera moves at the same real-world speed ---
	# --- at 30FPS and 240FPS monitors. 
	
	# Should make the camera smoothly glide from one place to the target(?)
	# ^^^ COMMENT NOT READ BY CODE!!!
	
	position = position.lerp(targetPosition, 1.0 - exp(-smoothingSpeed * delta))
	#<!-- position = ... -->
	# Updates the camera's actual screen position every frame.
	
	#<!-- position.lerp(targetPosition, weight) -->
	# Calls the built-in Linear Interpolation (lerp) method on 'position'.
	# 'lerp' finds a partway between the starting point and the desitation, ---
	# --- based on a percentage (weight, between 0.0 and 1.0). 
	#EXAMPLE:
	# A weight of .5 moves halfway there. 
	# A weight of .1 moves 10% of the remaining distance.
	# Because it closes a percentage of the remaining gap every frame, the ---
	# --- camera starts fast and gently slows to a stop as it approached ---
	# --- 'targetPosition'. 
	
	#<!-- 1.0 - exp(-smoothingSpeed * delta) -->
	# The math formula calculating that weight percentage so that smoothing ---
	# --- stays frame-rate independent. 
