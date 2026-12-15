extends Camera2D

@onready var scroll: VScrollBar = %PositionScroll

func _ready() -> void:
	scroll.value_changed.connect(_on_scroll)

func _on_scroll(value):
	print("SCROLL BAR VALUES: ", scroll.min_value, " ", scroll.value, " ", scroll.max_value)
	print("Updating Camera Position")
	position.y = -scroll.value - 1920
	## WARNING: subtracting the camera position by 1920 makes life
	## SO MUCH EASIER. If you're wondering why the camera is always offset
	## by 1920, now you know. Cheers!
	
