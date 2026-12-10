extends Control
@onready var track_name: LineEdit = $CanvasLayer/MarginContainer/VBoxContainer/TrackName
@onready var track_description: TextEdit = $CanvasLayer/MarginContainer/VBoxContainer/TrackDescription


func _ready() -> void:
	
	var Loaded = GlobalTrackScene.Track
	var Config = ConfigFile.new()
	var err = Config.load("user://SavedTracks.cfg")
	var SectionNames = Config.get_sections()
	var SEC = SectionNames[Loaded]
	var Data = Config.get_value(SEC, "Data")
	print("err: ", err)
	track_name.text = SectionNames[Loaded]
	track_description.text = Data["Track Info"]["Description"] 
