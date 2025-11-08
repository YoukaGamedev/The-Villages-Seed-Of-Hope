extends Control


@onready var inventori = $"."
@onready var inv = $inv




func _on_button_pressed():
	inventori.visible = false
	inv.play()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
