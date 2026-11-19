extends OptionButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	for device in AudioServer.get_output_device_list():
		add_item(device)
	if Options.get_value("Global", "OutputDevice"):
		select(Options.get_value("Global", "OutputDevice"))
		AudioServer.output_device = get_item_text(selected)
	else:
		print("Didn't work! lmao")


func _on_item_selected(index: int) -> void:
	AudioServer.output_device = get_item_text(selected)
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	Options.set_value("Global", "OutputDevice", index)
	Options.save("user://options.cfg")
