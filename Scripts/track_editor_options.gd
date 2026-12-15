extends Control
@export var TRACKCONTROLLER: Node2D
func _on_return_pressed() -> void:
	queue_free()


func _on_save_pressed() -> void:
	TRACKCONTROLLER.save_track()


func _on_save_and_quit_pressed() -> void:
	await TRACKCONTROLLER.save_track()
	Load.LoadScene("res://Scenes/editor_levels.tscn")


func _on_quit_without_saving_pressed() -> void:
	Load.LoadScene("res://Scenes/editor_levels.tscn")
