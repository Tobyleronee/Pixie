extends Button
@onready var theme_upload: FileDialog = $ThemeUpload
@onready var options: Control = $"../../../.."

func _on_pressed() -> void:
	theme_upload.show()

func _on_theme_upload_file_selected(path: String) -> void:
	options.SaveToOptions("Global", "CustomTheme", path)
