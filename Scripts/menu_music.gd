extends AudioStreamPlayer

@export var IS_PLAYING: bool = false
@export var LAST_SONG: String
var dir_name := "user://music"


func play_music():
	if not IS_PLAYING:
		var Strm = AudioStreamMP3.new()
		var file_names := DirAccess.get_files_at(dir_name)
		print(file_names)
		var StreamRand
		StreamRand = file_names.get(randi_range(0, file_names.size()))
		while StreamRand == LAST_SONG:
			print("Re-attempting new song")
			StreamRand = file_names.get(randi_range(0, file_names.size()))
		var file = FileAccess.open("user://music/" + StreamRand, FileAccess.READ)
		Strm.data = file.get_buffer(file.get_length())
		stream = Strm
		LAST_SONG = StreamRand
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
