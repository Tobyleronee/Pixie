extends Tile
@onready var slide_bottom: TextureRect = $SlideBottom
@onready var slide_mid: TextureRect = $SlideMid
@onready var slide_top: TextureRect = $SlideTop

var ChangingScale = false
## extended script from the base tile class
## Slide tiles are hold variants of normal tiles that can be scaled
## vertically. SlideBottom does not change whatsoever, rather is the 
## pivot point. SlideMid changes its scale, SlideTop changes its position.
## SlideTop Pos variant: -279 (Position - 279)


## Temporary. May utilize the original CustomProperties variable in the future
@export var VerticalScale = 1.0:
	get:
		return VSCALE
	set(val):
		VSCALE = clamp(val, -100, 9999)
		if slide_mid:
			
			slide_mid.size.y = 250 + val
			slide_top.position.y = -val - 17.417
var VSCALE = 1.0

func _physics_process(delta: float) -> void:
	if ChangingScale:
		self.VerticalScale = position.y - get_global_mouse_position().y
		self.VerticalScale = clamp(self.VerticalScale, -100, 9999)
func _on_v_scale_drag_button_down() -> void:
	ChangingScale = true
	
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
	VarArray.append(self.VerticalScale)
	return VarArray

func _on_v_scale_drag_button_up() -> void:
	ChangingScale = false
