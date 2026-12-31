extends Window

@onready var vbox: VBoxContainer = $ScrollContainer/Vbox



func _on_close_requested() -> void:
	queue_free()

func _on_focus_exited() -> void:
	queue_free()
