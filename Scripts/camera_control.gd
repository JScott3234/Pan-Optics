extends XROrigin3D

@onready var movement := $".."

@export var sensitivity := 0.1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not get_viewport().use_xr:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
func _unhandled_input(event: InputEvent) -> void:
	if get_viewport().use_xr:
		return
	if event is InputEventMouseMotion:
		var look_dir = event.relative * -sensitivity
		
		rotation_degrees.x += look_dir.y
		rotation_degrees.x = clamp(rotation_degrees.x, -85.0, 85.0)
		
		movement.rotation_degrees.y += look_dir.x


func vector_2_input(_name: String, value: Vector2) -> void:
	pass # Replace with function body.
