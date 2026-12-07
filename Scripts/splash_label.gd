extends Label
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var winter_particle: CPUParticles2D = $"../../../../WinterParticle"
@onready var logo: TextureRect = $"../.."

var SplashList = []
func _ready() -> void:
	MenuMusic.play_music()
	if randi_range(1, 50) == 1:
		logo.texture = preload("uid://b6oab6ehlosg")
	var time = Time.get_datetime_dict_from_system()
	var month = time["month"]
	if month < 11:
		winter_particle.queue_free()
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	if Options.get_value("Global", "DisableSplash"):
		hide()
	else:
		animation_player.play("SplashTextLoop")
		var SplashFile = FileAccess.open("res://Assets/TextFiles/SplashTexts.txt", FileAccess.READ)

		while not SplashFile.eof_reached():
			var line = SplashFile.get_line()
			SplashList.append(line)
		print("Got ", len(SplashList), " Splash Texts")
		text = SplashList.pick_random()
