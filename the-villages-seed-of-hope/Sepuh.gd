extends Area3D

@onready var player = get_tree().current_scene.find_child("MC")
@onready var sepuh: CharacterBody3D = $".."

var canI = false

func _ready() -> void:
	player.hint.visible = false

func _on_body_entered(body):
	if body == player:
		canI = true
		player.hintShow()

func _on_body_exited(body):
	if body == player:
		canI = false
		player.hintHide()

func interaction():
	sepuh.interact()
	print(sepuh.name + " interacted.")
	

func _input(event):
	if event.is_action_pressed("interact") and canI:
		interaction()
		player.hintHide()
