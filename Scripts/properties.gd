extends Control
@onready var bar_hbox: HBoxContainer = $"../BarHbox"
@onready var prop_label: Label = $PropLabel
@onready var _rotation: LineEdit = $ScrollContainer/PropertiesHbox/Rotation
@onready var v_pos: LineEdit = $ScrollContainer/PropertiesHbox/VPos
@onready var hpos: LineEdit = $ScrollContainer/PropertiesHbox/Hpos
@onready var properties_hbox: HBoxContainer = $ScrollContainer/PropertiesHbox
@onready var tile_scale: LineEdit = $ScrollContainer/PropertiesHbox/TileScale
@onready var Get: Button = $ScrollContainer/PropertiesHbox/GET

@onready var vscale: LineEdit = $ScrollContainer/PropertiesHbox/VSCALE
@onready var dir: LineEdit = $ScrollContainer/PropertiesHbox/DIR

func _ready() -> void:
	Trackcontroller.TS.connect(_on_track_editor_ts)
	_rotation.text_changed.connect(_set_rotation)
	v_pos.text_changed.connect(_set_pos)
	hpos.text_changed.connect(_set_pos)
	Get.pressed.connect(_on_get)

func _on_track_editor_ts() -> void:
	if not Trackcontroller.SelectedTile == null:
		tile_scale.text = str(Trackcontroller._selected_tile.Scale.x)
		_rotation.text = str(Trackcontroller._selected_tile.Rotation)
		v_pos.text = str(Trackcontroller._selected_tile.position.y)
		hpos.text = str(Trackcontroller._selected_tile.position.x)
		if Trackcontroller.SelectedTile.TileID == "1":
			vscale.show()
			vscale.text_changed.connect(on_v_scale_changed)
			
		else:
			vscale.hide()
			vscale.text_changed.disconnect(on_v_scale_changed)
		if Trackcontroller.SelectedTile.TileID == "2":
			dir.show()
			dir.text_changed.connect(on_dir_changed)
		else:
			dir.hide()
			dir.text_changed.disconnect(on_dir_changed)
		self.show()
		bar_hbox.hide()
		Trackcontroller.SelectedTile.delete.connect(on_tile_deleted)
		prop_label.text = "Tile Properties of " + Trackcontroller._selected_tile.name
		#print(Trackcontroller.SelectedTile.name)
	else:
		hide()
		bar_hbox.show()
func on_tile_deleted():
	hide()
	bar_hbox.show()
func _set_rotation(val: float):
	print("Changed Rotation...")
	Trackcontroller.SelectedTile.Rotation = float(_rotation.text)
	Trackcontroller.SelectedTile.UpdateVars()
func on_v_scale_changed(new_text):
	Trackcontroller.SelectedTile.VerticalScale = float(new_text)

func on_dir_changed(new_text):
	Trackcontroller.SelectedTile.Direction = float(new_text)

func _set_pos(val: float):
	print("Changed Position...")
	Trackcontroller.SelectedTile.global_position = Vector2(val, val)
	Trackcontroller.SelectedTile.UpdateVars()


func _on_tile_scale_text_changed(new_text: String) -> void:
	print("Changed Scale...")
	Trackcontroller._selected_tile.scale = clamp(Vector2(float(new_text), float(new_text)), Vector2(0.2, 0.2), Vector2(5,5))
	Trackcontroller._selected_tile.UpdateVars()


func _on_rotation_text_changed(new_text: String) -> void:
	print("Changed Rotation...")
	Trackcontroller._selected_tile.rotation_degrees = float(new_text)
	Trackcontroller._selected_tile.UpdateVars()


func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("Escape"):
		hide()
		bar_hbox.show()
func _on_back_pressed() -> void:
	hide()
	bar_hbox.show()
	

func _on_get() -> void:
	print(Trackcontroller._selected_tile.GetTile())
	


func _on_v_pos_text_changed(new_text: String) -> void:
	Trackcontroller._selected_tile.position.y = float(new_text)
	Trackcontroller._selected_tile.UpdateVars()

func _on_hpos_text_changed(new_text: String) -> void:
	Trackcontroller._selected_tile.position.x = clamp(float(new_text), -50, 1080)
	Trackcontroller._selected_tile.UpdateVars()
