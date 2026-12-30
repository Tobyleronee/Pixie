extends VScrollBar

var scroll
var drag_screen = false
var location
func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	scroll = Options.get_value("Editor", "ScrollStrength")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				location = get_global_mouse_position().y
				drag_screen = true
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				value -= scroll * event.factor
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				value += scroll * event.factor
		if event is InputEventMouseButton and event.is_released():
			drag_screen = false
func _process(delta: float) -> void:
	if drag_screen and InputEventMouseButton:
		value += ((int(get_global_mouse_position().y) - int(location)) * scroll) * delta
