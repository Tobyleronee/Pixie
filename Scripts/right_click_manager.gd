extends Node

@onready var track_editor: Node2D = $".."

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("RightClick"):
		print("right clicked")
		var RightClickMenu = load("res://Scenes/right_click_menu.tscn").instantiate()
		for child in get_children():
			if "Window" in child.name or "RightClickMenu" in child.name:
				#print("Good Evening")
				child.queue_free()
		RightClickMenu.position = event.position
		RightClickMenu.get_child(0).get_child(0).get_child(0).pressed.connect(on_jump_to_start)
		RightClickMenu.get_child(0).get_child(0).get_child(1).pressed.connect(on_jump_to_end)
		RightClickMenu.get_child(0).get_child(0).get_child(3).pressed.connect(on_quick_save)
		add_child(RightClickMenu)

func on_jump_to_start():
	%PositionScroll.value = %PositionScroll.min_value
func on_jump_to_end():
	%PositionScroll.value = %PositionScroll.max_value
func on_quick_save():
	track_editor.save_track()
