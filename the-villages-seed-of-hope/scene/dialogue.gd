extends Resource
class_name Dialogue

@export_category("Information")
@export var name : String
@export_multiline var dialogue : String  # Menggunakan @export_multiline agar menjadi TextArea

@export_category("Linking Nodes")
@export var path_option : String
@export var options : Array[Dialogue]
