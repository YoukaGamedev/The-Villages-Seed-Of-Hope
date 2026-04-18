extends Control

@onready var inventori = $"."
@onready var inv = $inv
@onready var player = get_tree().current_scene.find_child("MC")

var pacul = load("res://IMG-20240901-WA0036-removebg-preview.png")
var potion = load("res://IMG-20240901-WA0035-removebg-preview.png")
var obj = load("res://IMG-20240901-WA0038-removebg-preview.png")

func _ready() -> void:
	usePaculPotion()

func _on_button_pressed():
	inventori.visible = false
	inv.play()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(_delta):
	if Input.is_action_just_pressed("pulihkan"):
		use_potion()

func use_potion():
	if $slot2/TextureRect.ATK <= 0:
		print("Potion habis!")
		return

	player.add_hp(20)
	$slot2/TextureRect.ATK -= 1
	print("Potion sisa:", $slot2/TextureRect.ATK)

func use_pacul():
	if $slot/TextureRect.ATK <= 0:
		print("Pacul rusak!")
		return

	$slot/TextureRect.ATK -= 1
	print("Durability pacul:", $slot/TextureRect.ATK)


func usePaculPotion():
	$slot/TextureRect.texture = pacul
	$slot/TextureRect.ATK = 1
	$slot2/TextureRect.texture = potion
	$slot2/TextureRect.ATK = 5
	$slot3/TextureRect.texture = obj
	$slot3/TextureRect.ATK = 1
	
	
