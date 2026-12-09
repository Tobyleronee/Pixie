extends Control
@export var TRACKCONTROLLER: Node2D
func _on_return_pressed() -> void:
	queue_free()


func _on_save_pressed() -> void:
	TRACKCONTROLLER.save_track()
