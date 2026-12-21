extends ColorRect
@onready var track_music: AudioStreamPlayer = %TrackMusic

var Speed = Trackcontroller.TrackSpeed
var Playing = false
var Dragging = false

func _ready() -> void:
	%Play.pressed.connect(on_play)
	%Pause.pressed.connect(on_pause)
	$Drag.button_down.connect(on_drag_down)
	$Drag.button_up.connect(on_drag_up)
	


func on_drag_up():
	Dragging = false
	
func on_drag_down():
	Dragging = true
	
func on_pause():
	Playing = false
	track_music.stop()
	
func on_play():
	position.y = %EditorCam.position.y + 1920
	Playing = true
	Speed = Trackcontroller.TrackSpeed
	
	print("Attempting to seek to:", str(-position.y/Speed))
	track_music.play()
	
	track_music.seek(-position.y/Speed)
func _process(delta: float) -> void:
	if Playing:
		position.y -= Speed * delta
		if Options.GetOption("Editor", "FollowSyncBar"):
			%EditorCam.position.y = position.y - 960
	elif Dragging:
		position.y = get_global_mouse_position().y


func _on_tile_passthrough(area: Area2D) -> void:
	pass # Replace with function body.


func _on_tile_exit(area: Area2D) -> void:
	pass # Replace with function body.
