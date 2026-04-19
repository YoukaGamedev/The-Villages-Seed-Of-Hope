extends State

@onready var collision = $"../../PlayerD/CollisionShape3D"
@onready var progress_bar = owner.find_child("ProgressBar")

var mc_entered: bool = false:
	set(value):
		mc_entered = value
		collision.set_deferred("visible", value)
		progress_bar.set_deferred("visible", value)

func transition():
		if mc_entered:
			get_parent().change_state("Follow")


func _on_player_d_body_entered(body):
	if body.name == "MC":
		mc_entered = true
