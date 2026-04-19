extends CollisionShape3D

@onready var camera = XRCamera3D

@onready var collision_shape : CapsuleShape3D = shape

func _physics_process(_delta: float) -> void:
	collision_shape.shape.height = camera.position.y
	position = Vector3(camera.position.x, camera.position.y/2, camera.position.z)
	rotation = Vector3(0.0, camera.rotation.y, 0.0)
