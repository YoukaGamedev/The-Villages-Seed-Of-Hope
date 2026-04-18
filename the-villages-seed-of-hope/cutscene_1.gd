extends Control

@onready var image: TextureRect = $UI/TextureRect
@onready var dialogue = $UI/Label
@onready var animation_player: AnimationPlayer = $UI/AnimationPlayer

var cutscene_text := {
	"s1": """Di suatu Tempat Yang jauh
	terdapat sebuah desa yang mula nya memiliki tanah yang sangat subur.""",

	"s2": """Berbagai macam jenis tanaman dapat tumbuh di sana""",
	
	"s3": """Namun suatu ketika
	desa tersebut mengalami sebuah bencana""",
	
	"s4": """dimana seluruh tanaman yang hidup di desa itu
	tiba tiba mati""",
	
	"s5": """bukan karna kekeringan ataupun hama
	tapi sebuah kutukan yang menyerang""",
	
	"s6": """namun ada harapan yang membangkitkan para warga
	untuk mematahkan kutukan tersebut""",
	
	"s7": """yaitu sebuah benih yang terdapat di sebuah tempat
	dipercaya mampu menghidupkan kembali desa ini """,
}

func _ready():
	animation_player.play("slide")
	await animation_player.animation_finished
	end_cutscene()

func set_cutscene(texture: Texture2D, text_id: String):
	image.texture = texture
	dialogue.play_text(cutscene_text[text_id])

func end_cutscene():
	print("Cutscene selesai")
	get_tree().change_scene_to_file("res://scene/loading.tscn")
	LoadingManager.load_scene("res://main.tscn")

func _input(event):
	if event.is_action_pressed("ui_accept"):
		if dialogue.is_typing:
			dialogue.skip()
		else:
			end_cutscene()
