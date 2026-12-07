extends Button
@onready var changelog: Panel = $"../../../Changelog"
@onready var changelog_text: RichTextLabel = $"../../../Changelog/VBoxContainer/ChangelogText"



func _on_pressed() -> void:
	changelog.show()
	changelog_text.text = FileAccess.get_file_as_string("res://Assets/TextFiles/Changelog.txt")


func _on_hide_pressed() -> void:
	changelog.hide()
