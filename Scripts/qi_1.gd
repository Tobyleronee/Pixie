extends ThemedButton

signal Select

@export var ID: int
func _ready() -> void:
	offset_transform_position.x = -750
	self.toggled.connect(tog)
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)
	self.pressed.connect(on_pressed)
	self.button_down.connect(on_button_down)
	self.button_up.connect(on_button_up)
	var twn = create_tween()
	twn.tween_property(self, "offset_transform_position:x", 0, .5).set_trans(Tween.TRANS_CUBIC)
func tog(toggled_on):
	if toggled_on:
		Select.emit(self)
