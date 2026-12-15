extends Panel
@onready var hot_bar_hbox: HBoxContainer = $HotBarScroll/HotBarHbox


func _on_hotbar_show_pressed() -> void:
	visible = !visible


func _on_hotbar_tile_selected() -> void:
	await get_tree().create_timer(0.01).timeout ## Artificially waits
	print("Recieved: ", Trackcontroller.HotbarSelected)
