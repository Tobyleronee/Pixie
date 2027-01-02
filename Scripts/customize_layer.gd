extends Panel
@onready var customize_layer_node: Control = $".."
@onready var layer_01: Node2D = %Layer01
@onready var gameplay_toggle: Button = $"../../LayerHbox/GameplayToggle"



@export var TrackName: String = "Track"
@export var TrackDescription: String = "Track Description"
@export var TrackDifficulty: int = 0
@export var TrackTags: String = ""
@export var Song: String
@export var Background: String
@export var BackgroundColor = Color(0.0, 0.0, 0.0, 1.0)
@export var TrackSongName: String
@export var TrackSongArtist: String
@export var TrackSongLink: String ## Optional!
@export var TrackSpeed: float = 500.0
@export var TrackBPM: float
@export var TrackRows: int = 3
@export var TileScaleOffset: float

func GetCustomizeOptions():
	var TORETURN = [self.TrackName, self.TrackDescription, self.TrackDifficulty, self.TrackTags,
	self.Song, self.Background, self.BackgroundColor, self.TrackSongName, self.TrackSongArtist,
	self.TrackSongLink, self.TrackSpeed, self.TrackBPM, self.TrackRows, self.TileScaleOffset]
	## WARNING: CASE SENSITIVE. I'm aware how stupid this is.
	return TORETURN

func SetCustomizeOptions():
	self.TrackName = %TrackName.text
	self.TrackDescription = %TrackDescription.text
	self.TrackDifficulty = $"CustomizeLayerMargins/CustomizeLayerVbox/HBox 1/DifficultySelect".selected
	self.TrackTags = $"CustomizeLayerMargins/CustomizeLayerVbox/HBox 1/TagSelect".text ## TODO: UPDATE LATER
	if %TrackMusic.stream:
		self.Song = %TrackMusic.stream.get_path()
	else:
		self.Song = ""
	self.Background = $"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 2/BackgroundSelect/VideoDialog".current_path
	self.BackgroundColor = $"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 2/ColorSelect".color
	self.TrackSongName = $"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 3/SongName".text
	self.TrackSongArtist = $"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 3/SongArtist".text
	self.TrackSongLink = "" ##TODO: SET UP LATER
	self.TrackSpeed = float($"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 4/Speed".text)
	self.TrackBPM = float($"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 4/BPM".text)
	self.TrackRows = int($"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 4/Rows".text)
	self.TileScaleOffset = float($"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 5/ScaleOffset".text)
	print(GetCustomizeOptions())
	PopupGlobal.pop("Saved Options", ":3", $"../../..", 1)
	
func UpdateCustomizeOptions():
	%TrackName.text = Trackcontroller.Data["Track Info"]["Name"]
	%TrackDescription.text = Trackcontroller.Data["Track Info"]["Description"]
	## Diff Later
	$"CustomizeLayerMargins/CustomizeLayerVbox/HBox 1/TagSelect".text = str(Trackcontroller.Data["Track Info"]["Tags"])
	Trackcontroller.set_song(Trackcontroller.Data["Track Info"]["Song"], %TrackMusic)
	Trackcontroller.set_background(Trackcontroller.Data["Track Info"]["VideoFile"], %BackgroundVideo)
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 2/ColorSelect".color = Trackcontroller.Data["Track Info"]["BackgroundColor"]
	
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 3/SongName".text = Trackcontroller.Data["Track Info"]["SongTitle"]
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 3/SongArtist".text = Trackcontroller.Data["Track Info"]["Artist"]
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 4/Speed".text = str(Trackcontroller.Data["Track Info"]["Speed"])
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 4/BPM".text = str(Trackcontroller.Data["Track Info"]["BPM"])
	SetCustomizeOptions() ## To Update :3
func _on_options_toggled(toggled_on: bool) -> void:
	customize_layer_node.visible = true
	if gameplay_toggle.button_pressed:
		layer_01.hide()


func _on_apply_button_pressed() -> void:
	self.SetCustomizeOptions()
	customize_layer_node.visible = false
	if gameplay_toggle.button_pressed:
		layer_01.show()

func _on_scale_offset_text_changed(new_text: String) -> void:
	Trackcontroller.TileScaleOffset = float(new_text)

func _on_background_select_pressed() -> void:
	$"CustomizeLayerMargins/CustomizeLayerVbox/Hbox 2/BackgroundSelect/VideoDialog".show()
	

func _on_video_dialog_file_selected(path: String) -> void:
	Trackcontroller.set_background(path, %BackgroundVideo)

func _on_color_select_color_changed(color: Color) -> void:
	%BackgroundColor.color = color
