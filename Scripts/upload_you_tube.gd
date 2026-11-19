extends Button
@onready var canvas_layer: CanvasLayer = $"../../../../../../.."
@onready var file_name: LineEdit = $"../FileName"
@onready var progress: ProgressBar = $"../../../Progress"
@onready var panel: Panel = $"../../.."

@onready var link: LineEdit = $"../YouTubeLink"
func _on_pressed() -> void:
	if ".com" in link.text or "you.tube" in link.text or "youtube" in link.text or ".be" in link.text:
		var tween = create_tween()
		if not YtDlp.is_setup():
			tween.tween_property(progress, "value", 100, 10)
			YtDlp.setup()
			await YtDlp.setup_completed
		else:
			tween.tween_property(progress, "value", 100, 5)
		var download := YtDlp.download(link.text) \
			.set_destination("user://music/") \
			.set_file_name(file_name.text) \
			.convert_to_audio(YtDlp.Audio.MP3) \
			.start()
		
		assert(download.get_status() == YtDlp.Download.Status.DOWNLOADING)

		await download.download_completed
		print("Download completed !")
		panel.hide()
		var popup = preload("uid://c1mubqt6kcegi")
		var hi = popup.instantiate()
		hi.Header = "Video Downloaded!"
		hi.Content = "The video has successfully been downloaded."
		canvas_layer.add_child(hi)
		canvas_layer.move_child(hi, 0)
	else:
		var popup = preload("uid://c1mubqt6kcegi")
		var hi = popup.instantiate()
		hi.Header = "Invalid Link!"
		hi.Content = "That link won't work! If this is an error, contact support."
		canvas_layer.add_child(hi)
		canvas_layer.move_child(hi, 0)


func _on_cancel_button_pressed() -> void:
	panel.hide()
