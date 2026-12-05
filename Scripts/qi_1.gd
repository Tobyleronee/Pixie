extends ThemedButton

signal Select

@export var ID: int
func _ready() -> void:
	self.toggled.connect(tog)
	
func tog(toggled_on):
	if toggled_on:
		Select.emit(self)
