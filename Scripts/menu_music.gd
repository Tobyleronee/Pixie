extends AudioStreamPlayer

@export var IS_PLAYING: bool = false
@export var LAST_SONG: String
var dir_name := "user://music"
@export var QUEUE: Array
@export var CURR_ID: int
signal SET
func play_music(AT = null):
	if not Options.GetOption("Global", "MenuMusic"):
		print("Menu Music is currently disabled.")
		return
	if !self.finished.is_connected(_on_finished):
		self.finished.connect(_on_finished)
	if not MenuMusic.IS_PLAYING:
		var Strm = AudioStreamMP3.new()
		var file_names := DirAccess.get_files_at(dir_name)
		print(file_names)
		if !QUEUE:
			for item in file_names:
				QUEUE.append(item)
			QUEUE.shuffle()
			print("QUEUE: ", QUEUE)
		var file
		if AT != null:
			file = FileAccess.open("user://music/" + QUEUE[AT], FileAccess.READ)
		else:
			file = FileAccess.open("user://music/" + QUEUE[CURR_ID], FileAccess.READ)
			CURR_ID += 1
		if CURR_ID >= QUEUE.size():
			CURR_ID = 0

		Strm.data = file.get_buffer(file.get_length())
		stream = Strm
		MenuMusic.SET.emit()

		MenuMusic.IS_PLAYING = true
		print("Playing %s" % self.stream)
		play()
		
	#PopupGlobal.pop("Now Playing", "Now Playing" + StreamRand, get_tree().current_scene.get_node("CanvasLayer"))

func stop_music():
	stop()
	MenuMusic.IS_PLAYING = false

func skip():
	stop()
	MenuMusic.IS_PLAYING = false
	stream = null
	play_music()


func _on_finished() -> void:
	print("Song Finished! Advancing...")
	MenuMusic.IS_PLAYING = false
	play_music()
	
func Fade(val: float):
	if MenuMusic.IS_PLAYING:
		print("Fading Audio")
		var tween = get_tree().create_tween()
		tween.tween_property(MenuMusic, "volume_linear", val, 1).set_ease(Tween.EASE_OUT)
		await tween.finished
		stop_music()


func Fade_In():
	play_music()
	MenuMusic.IS_PLAYING = true
	print("Fading Audio in")
	var tween = get_tree().create_tween()
	tween.tween_property(MenuMusic, "volume_linear", 1, 1).set_ease(Tween.EASE_OUT)
		

func Toggle(check, val: float):
	if check != true:
		print("Fading Audio")
		var tween = get_tree().create_tween()
		tween.tween_property(MenuMusic, "volume_linear", val, 1).set_ease(Tween.EASE_OUT)
		await tween.finished
		stop_music()
	else:
		Fade_In()

func _notification(what):
	match what:
		MainLoop.NOTIFICATION_APPLICATION_FOCUS_OUT:
			MenuMusic.bus = "MenuMusic"
			
			## Will probably move this elsewhere but I figured
			## it's at least a nice QOL change
			## I'm also just pushing off doing other shit
			## God save the queen or sum shi
			Engine.max_fps = 10
		MainLoop.NOTIFICATION_APPLICATION_FOCUS_IN:
			MenuMusic.bus = "LevelMusic"
			Engine.max_fps = float(Options.GetOption("Global", "Framerate"))
