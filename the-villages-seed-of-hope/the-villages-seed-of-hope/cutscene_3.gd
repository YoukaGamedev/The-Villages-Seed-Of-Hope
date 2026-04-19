extends Node2D


func _ready():
	$AnimationPlayer.play("slide1")
	await get_tree().create_timer(14). timeout
	get_tree().change_scene_to_file("res://main.tscn")
