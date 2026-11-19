extends VScrollBar

var scroll

func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	scroll = Options.get_value("Editor", "ScrollStrength")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				value -= scroll * event.factor
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				value += scroll * event.factor
