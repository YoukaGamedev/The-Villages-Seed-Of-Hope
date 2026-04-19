extends Label

@export var typing_speed: float = 30.0  # huruf per detik

var full_text: String = ""
var char_index: float = 0.0
var is_typing: bool = false


func play_text(text: String) -> void:
	full_text = text
	char_index = 0.0
	is_typing = true
	self.text = ""


func _process(delta: float) -> void:
	if not is_typing:
		return

	char_index += typing_speed * delta
	self.text = full_text.substr(0, int(char_index))

	if int(char_index) >= full_text.length():
		self.text = full_text
		is_typing = false


func skip() -> void:
	if is_typing:
		self.text = full_text
		is_typing = false
