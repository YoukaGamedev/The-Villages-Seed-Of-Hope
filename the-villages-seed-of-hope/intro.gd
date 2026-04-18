extends Control

func _ready():
	$AnimationPlayer.play("fade in")
	await get_tree().create_timer(3). timeout
	$AnimationPlayer.play("fade out")
	await get_tree().create_timer(3). timeout
	get_tree().change_scene_to_file("res://scene/intro_2.tscn")


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://scene/intro_2.tscn")
