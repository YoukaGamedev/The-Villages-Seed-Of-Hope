extends Area3D

@onready var player = get_tree().current_scene.find_child("MC")
@onready var hud: CanvasLayer = $"../../../HUD"
@onready var sepuh: CharacterBody3D = $".."
@onready var inventori: Control = $"../../../HUD/inventori"


var canI = false

func _ready() -> void:
	hud.hint.visible = false

func _on_body_entered(body):
	if body == player:
		canI = true
		hud.hintShow()

func _on_body_exited(body):
	if body == player:
		canI = false
		hud.hintHide()

func interaction():
	sepuh.interact()
	print(sepuh.name + " interacted.")
	

func _input(event):
	if event.is_action_pressed("interact") and canI:
		interaction()
		inventori.usePaculPotion()
		hud.hintHide()
