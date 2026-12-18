extends Control


func _ready() -> void:	
	Options.ApplyOptions()
	Load.LoadScene("res://Scenes/home_page.tscn")
