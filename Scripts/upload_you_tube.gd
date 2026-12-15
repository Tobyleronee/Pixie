extends Button
@onready var canvas_layer: CanvasLayer = $"../../../../../../.."
@onready var file_name: LineEdit = $"../FileName"
@onready var progress: ProgressBar = $"../../../Progress"
@onready var panel: Panel = $"../../.."
@onready var link: LineEdit = $"../YouTubeLink"
@onready var track_editor: Node2D = $"../../../../../../../.."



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
		PopupGlobal.pop("Video Downloaded!", "The video has successfully been downloaded.", canvas_layer)
		track_editor.set_song("user://music/" + file_name.text + ".mp3", %TrackMusic)
	else:
		PopupGlobal.pop("Invalid Link!", "That link won't work! If you believe this is incorrect, please report the issue on GitHub.", canvas_layer)



func _on_cancel_button_pressed() -> void:
	panel.hide()

@onready var system_dialog: FileDialog = $"../../SystemUpload/SystemDialog"
@onready var user_dialog: FileDialog = $"../../UserUpload/UserDialog"
@onready var song_select: Button = $"../../../../CustomizeLayerMargins/CustomizeLayerVbox/Hbox 2/SongSelect"

func _on_system_upload_pressed() -> void:
	system_dialog.show()


func _on_system_dialog_file_selected(path: String) -> void:
	Trackcontroller.set_song(path, %TrackMusic)
	song_select.text = "Song: \n" + path
	song_select.tooltip_text = path


func _on_user_upload_pressed() -> void:
	user_dialog.show()
