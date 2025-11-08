extends Node3D

@onready var cam = $Camera3D
@onready var ray = $RayCast3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if ray.is_colliding():
		cam.global_transform.origin = lerp(cam.global_transform.origin, ray.get_collision_point(), 0.2)
	else:
		cam.global_transform.origin = $Node3D.global_transform.origin
