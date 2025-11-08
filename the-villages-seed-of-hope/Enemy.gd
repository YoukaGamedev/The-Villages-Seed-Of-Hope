extends CharacterBody3D

@onready var mc = $"../MC"

@onready var nav: NavigationAgent3D = $NavigationAgent3D

var speed = 11.5
var accel = 3.0
var current_path_index : int=0
var direction : Vector3
@onready var anim = $"babi hutan RIG(idle dan lari)/AnimationPlayer"


func _ready():
	set_physics_process(false)
	anim.play("Idle")

func _process(_delta):
	direction = mc.global_position
	
func _physics_process(_delta):
	var current_location = global_position
	var next_location = nav.get_next_path_position()
	var new_velocity = (next_location - current_location).normalized() * speed
	look_at(Vector3(mc.global_position.x, global_position.y, mc.global_position.z), Vector3.UP)
	velocity = new_velocity
	
	#velocity = new_velocity.move_toward(new_velocity, .25)
	move_and_slide()

func update_target_location(target_location):
	nav.target_position = target_location

func move_towards(target:Vector3):
	var direction = (target - position).normalized()

func _on_navigation_agent_3d_target_reached():
	print("in range")


func _on_area_3d_body_entered(body):
	if body == mc:
		set_physics_process(true)
		anim.play("lari")


func _on_dead_body_entered(body):
	if body.name == "MC":
		get_tree().change_scene_to_file("res://game_over.tscn")
