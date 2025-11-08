extends Node3D

@onready var animation_player: AnimationPlayer = $"MC use topi ( idle, jalan, lari memukul )/AnimationPlayer"

func idle():
	animation_player.speed_scale = 1
	animation_player.play("idle")

func walk():
	animation_player.speed_scale = 3
	animation_player.play("jalan")

func run():
	animation_player.speed_scale = 3
	animation_player.play("lari")

func punch():
	animation_player.speed_scale = 1
	animation_player.play("memukul")
	

func crawl():
	animation_player.speed_scale = 3
	animation_player.play("manjat")
