extends Node2D
@onready var position_scroll: VScrollBar = %PositionScroll

@onready var layer_01: Node2D = %Layer01


func _unhandled_input(event: InputEvent) -> void:

	
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			print("Attempting to place tile at", get_global_mouse_position())
			var TileToPlace
			TileToPlace = load("res://Scenes/basictile.tscn").instantiate()
				## More later
			TileToPlace.global_position = get_global_mouse_position()
			layer_01.add_child(TileToPlace)
## ALERT: hi lol
