extends TextureButton
class_name HotbarTileItem
@export var TileID: int = 0
@export var TileName: String = "Tile"

func _ready() -> void:
	self.pressed.connect(_on_pressed)
	Trackcontroller.HotbarChanged.connect(on_hotbar_change)
func _on_pressed() -> void:
	Trackcontroller.HotbarSelected = self.TileID
	Trackcontroller.HotbarChanged.emit()
	print(Trackcontroller.HotbarSelected)

func on_hotbar_change():
	if Trackcontroller.HotbarSelected == TileID:
		self_modulate.v = .5
	else:
		self_modulate.v = 1
