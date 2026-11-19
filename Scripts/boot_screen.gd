extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://user.cfg")
	if Options.get_value("Data", "FirstLaunch") == true:
		var UniqueID = randi_range(1, 999) ## temp
		Options.set_value("Data", "ID", UniqueID)
		Options.set_value("Data", "FirstLaunch", false)
		Options.save("user://user.cfg")
		Load.LoadScene("res://Scenes/home_page.tscn", true)
	else:
		Load.LoadScene("res://Scenes/home_page.tscn", true)
