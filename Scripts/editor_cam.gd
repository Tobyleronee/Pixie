extends Camera2D

@onready var scroll: VScrollBar = %PositionScroll

func _ready() -> void:
	scroll.value_changed.connect(_on_scroll)

func _on_scroll(value):
	print("SCROLL BAR VALUES: ", scroll.min_value, " ", scroll.value, " ", scroll.max_value)
	print("Changed Position!")
	position.y = -scroll.value
	
