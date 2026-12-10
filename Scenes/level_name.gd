extends LineEdit
@export var old_text: String
@export var ID: int
@onready var s: LineEdit = $"."
@onready var canvas_layer: CanvasLayer = $"../../../../.."
@onready var play_track: ThemedTextureButton = $"../PlayTrack"

func _ready() -> void:
	s.old_text = text.replacen(" ", "_")
	print("Old Text:", old_text)
	print("ID: ", s.ID)
	play_track.pressed.connect(_play_track)
	

func _play_track():
	GlobalTrackScene.Track = ID
	Load.LoadScene("res://Scenes/play_track.tscn")

func _on_text_submitted(new_text: String) -> void:
	print(new_text)
	var Config = ConfigFile.new()
	var err = Config.load("user://SavedTracks.cfg")
	if err != OK:
		return
	var Sections = Config.get_sections()
	var NM = Config.get_value(Sections[Sections.rfind(str(s.old_text), -1)], "Level")
	var Underscored = new_text.replacen(" ", "_")
	if Underscored in Config.get_sections():
		var popup = preload("uid://c1mubqt6kcegi")
		var hi = popup.instantiate()
		hi.Header = "Warning!"
		hi.Content = "A track with this name already\
		 exists! Please select a different name."
		canvas_layer.add_child(hi)
		canvas_layer.move_child(hi, 0)
	else:
		var popup = preload("uid://c1mubqt6kcegi")
		var hi = popup.instantiate()
		hi.Header = "Updated"
		hi.Content = "Your track has been updated."
		canvas_layer.add_child(hi)
		canvas_layer.move_child(hi, 0)
		print(Underscored)
		NM["Level Info"]["Name"] = Underscored
		Config.erase_section(s.old_text)
		Config.set_value(Underscored, "Level", NM)
		#Config.set_value(str(s.ID), s.old_text, new_text)
		s.old_text = text.replacen(" ", "_")
		Config.save("user://SavedTracks.cfg")
		
