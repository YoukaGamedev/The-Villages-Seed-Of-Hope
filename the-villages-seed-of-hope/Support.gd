extends Control

func _ready():
	$AnimationPlayer.play("fade in")
	await get_tree().create_timer(7). timeout
	$AnimationPlayer.play("fade out")
	await get_tree().create_timer(7). timeout
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene("res://menu.tscn")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://menu.tscn")
