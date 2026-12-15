extends ThemedTextureButton



func _on_pressed() -> void:
	var Opt = preload("uid://djbbhi7uek2fo").instantiate()
	Opt.TRACKCONTROLLER = $"../../.."
	Canvas.add_child(Opt)
	Canvas.move_child(Opt, Canvas.get_children().size())

func _ready() -> void:
	MenuMusic.Fade(0)
