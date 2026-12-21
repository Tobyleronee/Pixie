extends Control


@onready var vbox: VBoxContainer = $ScrollContainer/VBOX

func _ready() -> void:
	on_set()


func on_set():
	var cursor = 0
	print("SET")
	for item in MenuMusic.QUEUE:
		var Q: ThemedButton = $ScrollContainer/VBOX/QI1
		var DUPE = Q.duplicate()
		DUPE.text = item.replace(".mp3", "")
		DUPE.show()
		
		DUPE.ID = cursor
		if cursor == 0:
			DUPE.button_pressed = true
		DUPE.name = item
		DUPE.tooltip_text = item
		DUPE.Select.connect(on_song_toggle)
		print("Added Item: ", DUPE)
		vbox.add_child(DUPE)
		cursor += 1
		await get_tree().create_timer(.02).timeout

func _on_close_pressed() -> void:
	queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Escape"):
		queue_free()

func on_song_toggle(NODE):
	MenuMusic.IS_PLAYING = false
	MenuMusic.play_music(NODE.ID)
	print("toggling queue from point: ", NODE.name)
	for child in vbox.get_children():
		if child.button_pressed and child != NODE:
			child.button_pressed = false
