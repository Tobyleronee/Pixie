extends Node2D
@onready var position_scroll: VScrollBar = %PositionScroll

@onready var layer_01: Node2D = %Layer01


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			print("Attempting to place tile at", get_global_mouse_position())
			var TileToPlace
			if layer_01.visible:
				match Trackcontroller.HotbarSelected:
					0:
						TileToPlace = load("res://Assets/Tiles/TileScenes/basictile.tscn").instantiate()
					1:
						TileToPlace = load("res://Assets/Tiles/TileScenes/slidetile.tscn").instantiate()
					2:
						TileToPlace = load("res://Assets/Tiles/TileScenes/flicktile.tscn").instantiate()
				TileToPlace.global_position = get_global_mouse_position()
				TileToPlace.scale *= Vector2(Trackcontroller.TileScaleOffset, Trackcontroller.TileScaleOffset)
				layer_01.add_child(TileToPlace)
