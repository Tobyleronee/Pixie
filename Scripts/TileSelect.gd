extends TextureButton
class_name HotbarTileItem
@export var TileID: int = 0
@export var TileName: String = "Tile"

func _ready() -> void:
	self.pressed.connect(_on_pressed)

func _on_pressed() -> void:
	
	print(Trackcontroller.SelectedTile)
