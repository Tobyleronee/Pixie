extends Button
@onready var parental_window: Window = $"../../../ParentalWindow"
@onready var line_edit: LineEdit = $"../../../ParentalWindow/HBoxContainer/LineEdit"


func _ready() -> void:
	if randi_range(0, 50) == 0:
		show()
	else:
		hide()

func _on_pressed() -> void:
	parental_window.show()
@onready var options: Control = $"../../.."


func _on_submit_pressed() -> void:
	if line_edit.text != "4489":
		get_tree().quit()
	else:
		parental_window.hide()
		var popup = preload("uid://c1mubqt6kcegi")
		var hi = popup.instantiate()
		hi.Header = "Die."
		hi.Content = "I'm just kidding don't die that wouldn't be very good"
		options.add_child(hi)
		options.move_child(hi, 0)
