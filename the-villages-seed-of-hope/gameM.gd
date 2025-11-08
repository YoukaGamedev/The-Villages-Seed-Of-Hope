extends Node

var coins = 0
@onready var coin = $VBoxContainer/CanvasLayer/coinS

func _add_coin():
	coins += 1
	coin.text = str(coins)

func _physics_process(delta):
	if coins == 6:
		get_tree().change_scene_to_file("res://loading4.tscn")
