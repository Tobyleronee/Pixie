extends Node2D
@onready var label: Label = $Label
@onready var place_tile: Node2D = $"../PlaceTile"

@export var DelMargin: int = 250

func _process(delta: float) -> void:
	position = get_global_mouse_position()
	if get_global_mouse_position().x > get_viewport().get_visible_rect().size.x - DelMargin or get_global_mouse_position().x < DelMargin:
		modulate = Color(1.0, 0.0, 0.0, 1.0)
	else:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
