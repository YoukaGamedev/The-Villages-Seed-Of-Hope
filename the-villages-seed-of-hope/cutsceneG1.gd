extends Node2D

func _ready():
	$AnimationPlayer.play("slide1")
	await get_tree().create_timer(5.3). timeout
	get_tree().change_scene_to_file("res://cutsceneG2.tscn")
