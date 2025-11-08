extends Area3D

@onready var transition = $"../transition"


func _on_body_entered(body):
	if body.name == "MC":
		transition.play("fade_out")
		await transition.animation_finished
		get_tree().change_scene_to_file("res://loading1.tscn")

