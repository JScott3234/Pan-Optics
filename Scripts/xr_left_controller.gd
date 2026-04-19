extends XRController3D

# This should point to your CharacterBody3D node
@onready var player_body := $"../.." 

func vector_2_input(input_name: String, value: Vector2) -> void:
	if input_name == "primary":
		# direction based on current global orientation
		# global_transform.basis to align movement with the world/body
		var forward = player_body.global_transform.basis.z
		var right = player_body.global_transform.basis.x
		
		# direction based on the thumbstick input
		var direction = (forward * -value.y) + (right * value.x)
		
		player_body.movement(Vector2(direction.x, direction.z))
