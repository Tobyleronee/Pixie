extends Node2D
@onready var row_layer: Node2D = $"."

### Center: ScreenSize / 2

### 1080 / 3 * 0 = 0
### 1080 / 3 * 1 = 360
### 1080 / 3 * 2 = 720

### 1080 / i * rows
### 1080 / 0 * 3 = inf
### 1080 / 1 * 3 = 3240

func update_rows() -> void:
	for child in get_children():
		child.queue_free()
	print("Removed children")
	var size = Vector2(1080, 1920)
	print("Screen Center: ", size/2)
	var CurPos = 0.0
	#Trackcontroller.EditorRows = 5
	var SplitMid = size.x/Trackcontroller.EditorRows/2
	Trackcontroller.EditorRowDistance = SplitMid
	Trackcontroller.EditorRowPositions = []
	
	for i in range(Trackcontroller.EditorRows):
		var dupe = load("res://Scenes/row_icon.tscn").instantiate()
		dupe.global_position.x = CurPos
		dupe.show()
		dupe.global_position.x += SplitMid
		Trackcontroller.EditorRowPositions.append(dupe.global_position.x)
		add_child(dupe)
		CurPos += size.x/Trackcontroller.EditorRows
		print(CurPos)
		print("Placed: ", i, "at: ", dupe.position)



func _ready() -> void:
	update_rows()
 
func _on_rows_text_changed(new_text: String) -> void:
	Trackcontroller.EditorRows = int(new_text)
	update_rows()
