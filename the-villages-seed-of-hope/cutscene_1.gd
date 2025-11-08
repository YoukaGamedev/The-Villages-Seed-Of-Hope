extends Node2D

func _ready():
	$AnimationPlayer.play("slide1")
	await get_tree().create_timer(11). timeout
	get_tree().change_scene_to_file("res://cutscene_2.tscn")
