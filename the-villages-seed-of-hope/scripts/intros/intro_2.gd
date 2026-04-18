extends Control

@onready var fade: ColorRect = $ColorRect
@onready var title: Label = $Label

func _ready():
	start_intro()

func start_intro():
	# awal layar hitam
	fade.modulate.a = 1.0
	
	# 🔹 Fade in (1 detik)
	var t = create_tween()
	t.tween_property(fade, "modulate:a", 0.0, 1.0)
	
	await t.finished
	
	# 🔹 tampil selama 6 detik
	await get_tree().create_timer(6.0).timeout
	
	# 🔹 Fade out (1 detik)
	var t2 = create_tween()
	t2.tween_property(fade, "modulate:a", 1.0, 1.0)
	
	await t2.finished
	
	# pindah ke menu / scene berikutnya
	get_tree().change_scene_to_file("res://main.tscn")

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://main.tscn")
