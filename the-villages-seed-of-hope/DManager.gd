extends Node2D

@export var n_button : PackedScene
@onready var player = get_tree().current_scene.find_child("MC")
@onready var hud = get_tree().current_scene.find_child("HUD")

var dialogue : Dialogue:
	set(value):
		dialogue = value
		
		%Name.text = value.name
		%Dialogue.play_text(value.dialogue)
		
		reset_options()
		add_buttons(value.options)
		
		await get_tree().create_timer(0.5).timeout
		%Options.show()

func _ready() -> void:
	%UI.visible = false

func reset_options():
	for child in %Options.get_children():
		child.queue_free()
	%Options.hide()	

func add_buttons(options):
	for option in options:
		var button = n_button.instantiate()
		button.dialogue = option
		%Options.add_child(button)

func hide_dialogue():
	%UI.hide()
	player.unstand()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func show_dialogue():
	%UI.show()
	player.stand()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
