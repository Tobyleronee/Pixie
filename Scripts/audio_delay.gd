extends LineEdit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	if Options.get_value("Global", "AudioDelay"):
		text = str(Options.get_value("Global", "AudioDelay"))
func _on_text_changed(new_text: String) -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	Options.set_value("Global", "AudioDelay", int(new_text))
	Options.save("user://options.cfg")
