extends Tile
@onready var dir: TextureButton = $Dir

var DIR: float
@export var Direction: float = 0:
	get:
		return DIR
	set(val):
		dir.rotation = deg_to_rad(val)
		
		DIR = val

func _on_dir_button_down() -> void:
	while dir.button_pressed:
		if dir.global_position.distance_to(get_global_mouse_position()) > 100:
			dir.rotation = dir.global_position.angle_to_point(get_global_mouse_position())
		await get_tree().create_timer(0.01).timeout
func _on_dir_button_up() -> void:
	self.Direction = rad_to_deg(dir.rotation)
	
func GetTile():
	UpdateVars()
	var VarArray = []
	## ARRAY:
	## [Tyle Type, Tyle #, X, Y, Rotation, Scale, VScale]
	VarArray.append(self.TileID)
	VarArray.append(self.ID)
	VarArray.append(self.Position.x)
	VarArray.append(self.Position.y)
	VarArray.append(self.Rotation)
	VarArray.append(self.Scale.x) ## X & Y are always* the same
	VarArray.append(self.Direction)
	return VarArray
