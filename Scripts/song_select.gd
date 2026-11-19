extends Button
@onready var song_upload_panel: Panel = $"../../../../SongUploadPanel"



func _on_pressed() -> void:
	song_upload_panel.visible = !song_upload_panel.visible
