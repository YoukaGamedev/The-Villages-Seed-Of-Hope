extends Area3D

@onready var coin = $"../HUD/coinS"
@onready var audio_stream_player_2 = $"../AudioStreamPlayer2"

var coins = 0

func _add_coin():
	coins += 1
	coin.text = str(coins)

func _on_body_entered(body):
	if body.name == "MC" and coins == 1:
		get_tree().change_scene_to_file("res://bad ending.tscn")
		audio_stream_player_2.play()
	elif body.name == "MC" and coins == 0:
		get_tree().change_scene_to_file("res://cutsceneG1.tscn")
		audio_stream_player_2.play()
