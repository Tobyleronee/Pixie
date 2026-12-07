extends ThemedButton

signal Select

@export var ID: int
func _ready() -> void:
	self.toggled.connect(tog)
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)
	self.pressed.connect(on_pressed)
	self.button_down.connect(on_button_down)
	self.button_up.connect(on_button_up)
	
func tog(toggled_on):
	if toggled_on:
		Select.emit(self)
