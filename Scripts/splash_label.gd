extends Label
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var winter_particle: CPUParticles2D = $"../../../../WinterParticle"
@onready var logo: TextureRect = $"../.."

var SplashList = []
func _ready() -> void:
	MenuMusic.play_music()
	if randi_range(1, 500) == 1:
		logo.texture = preload("uid://b6oab6ehlosg")

	var month = Time.get_datetime_dict_from_system()["month"]
	if month < 11:
		winter_particle.queue_free()

	if Options.GetOption("Global", "DisableSplash"):
		get_parent().queue_free()
	else:
		animation_player.play("SplashTextLoop")
		var SplashFile = FileAccess.open("res://Assets/TextFiles/SplashTexts.txt", FileAccess.READ)

		while not SplashFile.eof_reached():
			var line = SplashFile.get_line()
			SplashList.append(line)
		print("Got ", len(SplashList), " Splash Texts")
		text = SplashList.pick_random()
