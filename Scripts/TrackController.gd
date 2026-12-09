extends Node2D

### This is gonna be the main controller script for all of the
### data related to the current track. This is likely a very
### sensitive script, so be careful when messing with it!

@export var EditorLayer: int = 0 ## Layer 0: Gameplay, Layer 1: Effects
@export var EditorRows: int = 3
@export var EditorRowPositions: Array
@export var EditorRowDistance: float
@export var TrackLength: float ## Track Length determined by the highest Tile Y
## Pos.
@export var TrackSpeed: float = 500 ## Should default to 500
@export var TotalTiles: int = 0 ## Controls the total amount of tiles in a track.
## Will update when told to, via the save system or placing tiles.
## WILL NOT BE ACCURATE AFTER A TILE HAS BEEN DELETED OR BEFORE SAVING!! 
@export var _selected_tile: Tile ## fuck this stupid engine I fucking
## hate godot fuck godot fuck godot fuck godot fuck godot
@export var SelectedTile: Tile = null: ## The currently selected tile
	set(val):
		Trackcontroller._selected_tile = val
		Trackcontroller.TileSelected()
		
		print(Trackcontroller._selected_tile)
	get():
		return _selected_tile



var Data = {
	"Track Info": {
	"Name": "Unnamed",
	"Description": "N/A",
	"Tags": "N/A",
	"Author": "Beta", ## To be used in the future
	"Song": "N/A",
	"VideoFile": "N/A",
	"BackgroundColor": Color(),
	"Artist": "N/A",
	"SongTitle": "N/A",
	"SongLink": "N/A", ## Link to download the song if hosted online.
	"Difficulty": "Easy",
	"Rows": 3,
	"Length": 200,

	"Version": ProjectSettings.get_setting("application/config/version")

},
	"Track Data": { ## 0.1.2 changes the internal names of these
		## to use "track" instead of "level". Surely I won't regret
		## This later, right?

}
}
### Used to reset the track upon request.
var DefaultData = Data

@onready var row_button: Button = $CanvasLayer/Detached/RowContainer/RowButton
@onready var area_box: CollisionShape2D = $CanvasLayer/Detached/RowContainer/RowButton/RowArea/AreaBox
@onready var properties: Control = $CanvasLayer/EditorGUI/BottomBar/Properties
@onready var bottom_bar: Panel = $CanvasLayer/EditorGUI/BottomBar
signal TS


func TileSelected():
	print("Word")
	TS.emit()


func UpdateLength():
	if %PositionScroll:
		%PositionScroll.max_value = (Trackcontroller.TrackLength)+1000
		print("Updated Track Length:", Trackcontroller.TrackLength)
@onready var layer_01: Node2D = %Layer01
@onready var layer_02: Node2D = %Layer02


@onready var track_music: AudioStreamPlayer = %TrackMusic
## Setting the song should not be difficult. This function should stream
## line the process, making it incredibly simple to just change the song,
## especially when reloading a track multiple times.
func set_song(file: String):
	if track_music:
		var FILE = FileAccess.open(file, FileAccess.READ)
		var STR
		STR.data = FILE.get_buffer(FILE.get_length())
		track_music.stream = STR
	else:
		print("Can't set the song: node missing!")

@onready var customize_layer: Panel = %CustomizeLayer
func save_track():
	save() ## This allows the saving function to work properly in-scene.
	
func save():
	
	### SAVE PREFERENCES
	var DICT = DefaultData
	var i = 0
	var Properties = customize_layer.GetCustomizeOptions()
	for item in DICT["Track Info"]:
		DICT["Track Info"][item] = Properties[i]
		i += 1

	### SAVE TILES
	var tile
	i = 0
	for child in layer_01.get_children():
		tile = child.GetTile()
		DICT["Track Data"][str(i)] = tile
		i += 1
	print(DICT)
	
	var CFG = ConfigFile.new()
	var err = CFG.load("user://SavedTracks.cfg")
	if err != OK:
		print("The file probably doesn't exist yet, but it's fine because we like ignoring errors around here")
	CFG.set_value(customize_layer.TrackName, "Data", DICT)
	CFG.save("user://SavedTracks.cfg")
	PopupGlobal.pop("Saved Track!", "Your track is now saved. Feel free to close Pixie now.", $CanvasLayer, 3)

func _on_gameplay_toggle_toggled(toggled_on: bool) -> void:
	layer_01.visible = toggled_on


func _on_effect_toggle_toggled(toggled_on: bool) -> void:
	layer_02.visible = toggled_on


func _on_speed_text_changed(new_text: String) -> void:
	Trackcontroller.TrackSpeed = float(new_text)
