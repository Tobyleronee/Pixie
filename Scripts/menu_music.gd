extends AudioStreamPlayer

var dir_name := "user://music"


func play_music():
	var Strm = AudioStreamRandomizer.new()
	var file_names := DirAccess.get_files_at(dir_name)
#	Strm.streams = file_names

	stream = Strm
	print("Playing %s" % stream)
	play()

func stop_music():
	stop()

func skip():
	stop()
	stream = null
	play_music()
