extends Node2D
@onready var label: Label = $Label

@export var DelMargin: int = 250
func _ready() -> void:
	print(get_viewport().get_visible_rect().size)

func _process(delta: float) -> void:
	position = get_global_mouse_position()
	label.text = str(get_global_mouse_position())
	if get_global_mouse_position().x > get_viewport().get_visible_rect().size.x - DelMargin or get_global_mouse_position().x < DelMargin:
		modulate = Color(1.0, 0.0, 0.0, 1.0)
	else:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
