extends Control
@onready var VC: VBoxContainer = $CanvasLayer/Panel/ScrollContainer/VBoxContainer
@onready var level_det_container: HBoxContainer = $CanvasLayer/Panel/ScrollContainer/VBoxContainer/TestContainer

func _ready() -> void:
	if !MenuMusic.IS_PLAYING:
		MenuMusic.Fade_In()
		## Music Unpauser if returning from editor
	var MusicFolder = "user://music"
	DirAccess.make_dir_absolute(MusicFolder)
	print("Got Folder: MusicFolder 'user://music'")
	var Config = ConfigFile.new()
	var err = Config.load("user://SavedTracks.cfg")
	print("err: ", err)
	var i = 0
	for section in Config.get_sections():
		var Dupe = level_det_container.duplicate()
		var SectionNames = Config.get_sections()
		print(SectionNames)
		Dupe.get_child(0).text = SectionNames[i].replacen("_", " ") ## TrackName
		Dupe.get_child(0).tooltip_text = SectionNames[i].replacen("_", " ") ## TrackName Tooltip
		Dupe.get_child(1) ## DeleteTrack
		Dupe.get_child(2).ID = i ## Edit Track
		Dupe.visible = true
		VC.add_child(Dupe)
		VC.move_child(Dupe, 0)
		print("Added Track to List: ", section)
		i += 1
