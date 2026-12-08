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
	"SongLink": "N/A", ## Link to download the song if hosted online.
	"Artist": "N/A",
	"SongTitle": "N/A",
	"VideoFile": "N/A",
	"VideoLink": "N/A",
	"BackgroundColor": Color(),
	"Difficulty": "Easy",
	"Length": 200,
	"Rows": 3,
	"Version": ProjectSettings.get_setting("application/config/version")

},
	"Track Data": { ## 0.1.2 changes the internal names of these
		## to use "track" instead of "level". Surely I won't regret
		## This later, right?

}
}
### Used to reset the track upon request.
var DefaultData = {
	"Track Info": {
	"ID": -1,
	"Name": "Unnamed",
	"Description": "N/A",
	"Tags": "N/A",
	"Author": "Dev",
	"Song": "res://Music/Alone With Me - Good Kid.mp3",
	"Artist": "N/A",
	"SongFile": "N/A",
	"VideoFile": "N/A",
	"BackgroundColor": Color(),
	"Difficulty": "Easy",
	"Dust": 1.0,
	"Speed": 500,
	"Length": 0,
	"Rows": 3,
	"Version": "0.1.2"
},
	"Track Data": {

}
}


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


func _on_gameplay_toggle_toggled(toggled_on: bool) -> void:
	layer_01.visible = toggled_on


func _on_effect_toggle_toggled(toggled_on: bool) -> void:
	layer_02.visible = toggled_on


func _on_speed_text_changed(new_text: String) -> void:
	Trackcontroller.TrackSpeed = float(new_text)
