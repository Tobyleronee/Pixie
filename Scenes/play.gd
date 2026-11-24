extends ThemedTextureButton
@onready var canvas_layer: CanvasLayer = $"../../.."

func _pressed() -> void:
	PopupGlobal.pop("hello", "this is a test", canvas_layer)
