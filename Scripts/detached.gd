extends Control


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("RightClick"):
		print("right clicked")
		var RightClickMenu = load("res://Scenes/right_click_menu.tscn").instantiate()
		for child in get_children():
			if "Window" in child.name or "RightClickMenu" in child.name:
				#print("Good Evening")
				child.queue_free()
		RightClickMenu.position = event.position
		add_child(RightClickMenu)
		RightClickMenu.SaveTrack.connect(on_track_save)
@onready var track_editor: Node2D = $"../.."

func on_track_save():
	track_editor.save_track()
