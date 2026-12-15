extends Tile
@onready var slide_bottom: TextureRect = $SlideBottom
@onready var slide_mid: TextureRect = $SlideMid
@onready var slide_top: TextureRect = $SlideTop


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
		VSCALE = val
		slide_mid.size.y = 250 + val
		slide_top.position.y = -val - 17.417
var VSCALE = 1.0
