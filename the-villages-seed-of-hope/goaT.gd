extends Area3D

@onready var transition = $"../transition"

var canI = false

func _on_body_entered(body):
	if body.name == "MC":
		$"../HUD/hint".text = "Tekan E untuk lanjut"
		$"../HUD".hintShow()
		canI = true

func _on_body_exited(body: Node3D) -> void:
	if body.name == "MC":
		$"../HUD".hintHide()
		canI = false

func nextworld():
		transition.play("fade_out")
		await transition.animation_finished
		get_tree().change_scene_to_file("res://scene/loading.tscn")
		LoadingManager.load_scene("res://main_4.tscn")

func _input(event):
	if event.is_action_pressed("interact") and canI:
		nextworld()
