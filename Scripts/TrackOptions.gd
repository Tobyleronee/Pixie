extends ThemedTextureButton



func _on_pressed() -> void:
	var Opt = preload("uid://djbbhi7uek2fo").instantiate()
	Canvas.add_child(Opt)
