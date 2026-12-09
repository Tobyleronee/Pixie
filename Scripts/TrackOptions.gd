extends ThemedTextureButton



func _on_pressed() -> void:
	var Opt = preload("uid://djbbhi7uek2fo").instantiate()
	Opt.TRACKCONTROLLER = $"../../.."
	Canvas.add_child(Opt)

func _ready() -> void:
	MenuMusic.Fade(0)
