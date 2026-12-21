extends ThemedTextureButton

@export var ID: int
@onready var s: TextureButton = $"."
@onready var level_name: LineEdit = $"../LevelName"

func _on_pressed() -> void:
	Trackcontroller.TrackToLoad = level_name.text
	Load.LoadScene("res://Scenes/track_editor.tscn", false, "Loading Track: " + level_name.text)
