extends Window

@onready var vbox: VBoxContainer = $ScrollContainer/Vbox


signal JumpToStart
signal JumpToEnd
signal HideUI
signal SaveTrack
signal PlayTrack
signal ResetTrack
signal ViewHitboxes
signal ReloadSong
signal ReloadVideo
signal ViewDebugInfo
signal ViewDevInfo
signal ExportTrack
signal ShareTrack

var Signals = [JumpToStart, JumpToEnd, HideUI, SaveTrack, PlayTrack, ResetTrack, ViewHitboxes,
ReloadSong, ReloadVideo, ViewDebugInfo, ViewDevInfo, ExportTrack, ShareTrack]

## TOTAL BUTTONS DONE:
## - Save Track
## 1/13

func _ready() -> void:
	var i = 0
	for child in vbox.get_children():
		child.pressed.connect(Signals[i])
		i += 1
func _on_close_requested() -> void:
	queue_free()


func _on_focus_exited() -> void:
	queue_free()
