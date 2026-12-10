extends AudioStreamPlayer

@export var IS_PLAYING: bool = false
@export var LAST_SONG: String
var dir_name := "user://music"
@export var QUEUE: Array
@export var CURR_ID: int
signal SET
func play_music(AT = null):
	if not IS_PLAYING:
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
	MenuMusic.IS_PLAYING = false
	play_music()
	
func Fade(val: float):
	if MenuMusic.IS_PLAYING:
		print("Fading Audio")
		var tween = get_tree().create_tween()
		tween.tween_property(MenuMusic, "volume_linear", val, 1).set_ease(Tween.EASE_OUT)
		
		
func _notification(what):
	match what:
		MainLoop.NOTIFICATION_APPLICATION_FOCUS_OUT:
			MenuMusic.bus = "MenuMusic"
		MainLoop.NOTIFICATION_APPLICATION_FOCUS_IN:
			MenuMusic.bus = "LevelMusic"
