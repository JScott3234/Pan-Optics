extends CharacterBody3D

@onready var collision : CollisionShape3D = $CollisionShape3D

@export var speed = 2.5

func _physics_process(_delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * get_process_delta_time()
	if not get_viewport().use_xr:
		var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		movement(input_dir)

	move_and_slide()
	
func movement(input_dir : Vector2):
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	var direction := (collision.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
