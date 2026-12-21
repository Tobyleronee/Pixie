extends TextureButton
class_name Tile
### This is the class for the editor tiles. This will be used
### as the base for all future tiles and existing tiles.
### This will serve as a means to condense the tile creation process
### for the future.

@export_category("Tile Properties")
@export var TileID: String ## In editor name to refer to the tile
@export var TileName: String ## Human readable name for the tile
@export var TileLayer: Node2D ## Should be the $TileLayer node
@export var Area: Area2D
@export var UseCustomProperties: bool
@export_category("Advanced Tile Properties")
@export var Modded: bool ## Used in exclusively modded tiles.
@export_category("Individual Properties")
@export var ID: int ## For selecting logic, may be used later.
@export var Position: Vector2
@export var Scale: Vector2 ## If applicable
@export var Rotation: float
@export var CustomProperties: Dictionary
## IsPlacedManually determines whether or not the tile should snap it's position on the X & Y axis.
## When loading a track, they should not snap their position, especially since it removes a lot of
## precision.
@export var IsPlacedManually = true

### The vast majority of this code is lifted from the old
### tile code. This will hopefully allow for easier tile additions
### & less hundred+ line scripts. This will also hopefully allow for easier
### debugging. This was all added via the 0.1.2 update.
@export var Offset = size.x/2

var Options = ConfigFile.new()
var err = Options.load("user://options.cfg")
var TileNum
signal place
signal delete
var dragging = false
var offset = Vector2(0,0)
var json = JSON.new()
var path = "user://level.json"
var data = LevelController.DefaultLevelData
var VbarOffset = 1000
## There is currently an issue with rotated tiles that makes them
## not function properly. When dragged, they snap to the wrong
## location, and when saving and reloazding, their X position
## is always extremely innacurate.


## SIZE X: 438
## SIZE Y: 523.167

## 90:
## Switch Size X & Y


func GetTile():
	UpdateVars()
	var VarArray = []
	## ARRAY:
	## [Tyle Type, Tyle #, X, Y, Rotation, Scale, Custom]
	VarArray.append(self.TileID)
	VarArray.append(self.ID)
	VarArray.append(self.Position.x)
	VarArray.append(self.Position.y)
	VarArray.append(self.Rotation)
	VarArray.append(self.Scale.x) ## X & Y are always* the same
	if self.CustomProperties:
		for item in self.CustomProperties:
			VarArray.append(item)
	return VarArray

func GetCenter():
	## I HATE MATH :(((
	var SC = size*scale
	
	
	var Center = abs(SC.x * cos(rotation)) + abs(SC.y * sin(rotation))/2
	return Center

func UpdateVars():
	## Can be called outside of this script, can particularly be useful in
	## saving tracks, or to check precision.
	self.Position = global_position
	self.Scale = scale
	self.Rotation = rotation_degrees
	self.ID = Trackcontroller.TotalTiles
	self.Offset = GetCenter()
	print("Mid Point: ", str(self.Offset))

func _process(delta: float) -> void:
	if dragging == true:
		global_position = get_global_mouse_position() - offset


## Thank you eod from the Godot form, very cool!
func closest(my_number:int, my_array:Array)->int:
	# Initialize
	var closest_num:int
	var closest_delta:int = 0
	var temp_delta:int = 0
	# Loop through entire array
	for i in range(my_array.size()):
		if my_array[i] == my_number: return my_array[i] # exact match found!
		temp_delta = int(abs(my_array[i]-my_number))
		if closest_delta == 0 or temp_delta < closest_delta:
			closest_num = my_array[i]
			closest_delta = temp_delta
	# Return closest number found
	return closest_num


func _ready() -> void:
	Trackcontroller.TotalTiles += 1
	self.button_up.connect(_on_button_up)
	self.button_down.connect(_on_button_down)
	var size = Vector2(1080, 1920)
	if (-global_position.y)+VbarOffset > Trackcontroller.TrackLength:
		Trackcontroller.TrackLength = (-global_position.y)+VbarOffset
		get_tree().current_scene.UpdateLength()
	if self.IsPlacedManually:
		print("Manually Placing Tile...")
		Trackcontroller.SelectedTile = self
		#Trackcontroller.TileSelected()
		global_position.y = snapped(global_position.y, 100)
		global_position.x = closest(global_position.x-self.Offset, Trackcontroller.EditorRowPositions)-self.Offset
		global_position.y -= Offset
	print("Set At: ", global_position.x)
	UpdateVars()

func _on_button_up() -> void:
	dragging = false
	global_position.y = snapped(global_position.y, 100)
	print("ROW DIST: ", Trackcontroller.EditorRowDistance)
	if global_position.x > 1080:
		print("Tile Deleted: ", self)
		delete.emit()
		queue_free()
	elif global_position.x < -100:
		print("Tile Deleted: ", self)
		delete.emit()
		queue_free()
		
	global_position.x = closest(global_position.x+Offset, Trackcontroller.EditorRowPositions)-Offset

func _on_button_down() -> void:
	get_parent().move_child(self, get_parent().get_children().size())
	Trackcontroller.SelectedTile = $"."
	## Move tile to front
	offset = get_global_mouse_position() - global_position 
	dragging = true
	print("dragging...", global_position)
