extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func idle():
	animation_player.speed_scale = 1
	animation_player.play("Idle")

func walk():
	animation_player.speed_scale = 2
	animation_player.play("Walking_A")

func backward():
	animation_player.speed_scale = 2
	animation_player.play("Walking_Backwards")

func run():
	animation_player.speed_scale = 2
	animation_player.play("Running_A")

func prepare_attack():
	animation_player.speed_scale = 1
	animation_player.play("Idle_Combat")
	
func attack():
	animation_player.speed_scale = 2
	animation_player.play("1H_Melee_Attack_Jump_Chop")

func hurt():
	animation_player.speed_scale = 2
	animation_player.play("Hit_B")

func die():
	animation_player.speed_scale = 2
	animation_player.play("Death_A")
