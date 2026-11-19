extends ThemedTextureButton
@onready var canvas_layer: CanvasLayer = $"../../.."

func _pressed() -> void:
	var popup = preload("uid://c1mubqt6kcegi")
	var hi = popup.instantiate()
	hi.Header = "Unfinished"
	hi.Content = "At this time, the main tracks are not finished. \
	Check back later!"
	canvas_layer.add_child(hi)
	canvas_layer.move_child(hi, 0)
