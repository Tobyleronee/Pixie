extends Panel
@onready var customize_layer_node: Control = $".."
@onready var layer_01: Node2D = %Layer01
@onready var gameplay_toggle: Button = $"../../LayerHbox/GameplayToggle"


func _on_options_toggled(toggled_on: bool) -> void:
	customize_layer_node.visible = true
	if gameplay_toggle.button_pressed:
		layer_01.hide()


func _on_apply_button_pressed() -> void:
	customize_layer_node.visible = false
	if gameplay_toggle.button_pressed:
		layer_01.show()
