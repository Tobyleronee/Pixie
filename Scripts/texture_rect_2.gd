extends TextureRect
var Rotation = randf_range(-5, 5)

func _process(delta: float) -> void:
	rotation_degrees += Rotation * delta
	
func _ready() -> void:
	if Options.GetOption("Global", "DisableBGParticles"):
		$BackgroundParticles.queue_free()
	if Options.GetOption("Global", "DarkTheme"):
		texture = load("res://Assets/Textures/darkPurblePackground.jpg")
