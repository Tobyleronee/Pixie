extends TextureRect
var Rotation = randf_range(-5, 5)
func _process(delta: float) -> void:
	rotation_degrees += Rotation * delta
	
func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	if Options.get_value("Global", "DisableBGParticles"):
		$BackgroundParticles.queue_free()
	if Options.get_value("Global", "DarkTheme"):
		texture = load("res://Assets/Textures/darkPurblePackground.jpg")
