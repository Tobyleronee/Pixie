extends Node2D
@onready var label: Label = $Label
@onready var place_tile: Node2D = $"../PlaceTile"
@onready var debug_tile_offset_find: ColorRect = %DebugTileOffsetFind

@export var DelMargin: int = 250

func _ready() -> void:
	Trackcontroller.TS.connect(on_tile)
	
func on_tile():
	debug_tile_offset_find.position.x = Trackcontroller.SelectedTile.global_position.x - Trackcontroller.SelectedTile.Offset

func _process(delta: float) -> void:
	position = get_global_mouse_position()
	if Trackcontroller.SelectedTile:
		debug_tile_offset_find.position.x = Trackcontroller.SelectedTile.global_position.x - Trackcontroller.SelectedTile.Offset + Trackcontroller.SelectedTile.size.x*Trackcontroller.SelectedTile.scale.x
	if Trackcontroller.SelectedTile:
		label.text = "Position: " + str(get_global_mouse_position()) + "\n
		Tile Snap Distance: " + str(Trackcontroller.SelectedTile.Offset)
	else:
		label.text = "Position: " + str(get_global_mouse_position())
	if get_global_mouse_position().x > get_viewport().get_visible_rect().size.x - DelMargin or get_global_mouse_position().x < DelMargin:
		modulate = Color(1.0, 0.0, 0.0, 1.0)
	else:
		modulate = Color(1.0, 1.0, 1.0, 1.0)
