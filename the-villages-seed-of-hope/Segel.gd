extends StaticBody3D



@onready var babi = $"../babi"
@onready var enemy = $"../Enemy"
@onready var mc = $"../MC"





func _on_area_3d_body_entered(body):
	if body.name == "MC":
		enemy.visible = true
		babi.visible = false
		queue_free()
