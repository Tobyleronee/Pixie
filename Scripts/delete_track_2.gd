extends ThemedTextureButton
@onready var level_name: LineEdit = $"../LevelName"

func _on_pressed() -> void:
	var Config = ConfigFile.new()
	var err = Config.load("user://SavedTracks.cfg")
	print("err: ", err)
	Config.erase_section(level_name.text.replacen(" ", "_"))
	Config.save("user://SavedTracks.cfg")
	Load.Refresh()
	
