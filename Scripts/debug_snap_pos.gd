extends ColorRect
@export var Offset: int = 20
var Size = Vector2(1080, 1920)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	global_position.x = closest(get_global_mouse_position().x, Trackcontroller.EditorRowPositions)-Offset
	global_position.y = snappedf(get_global_mouse_position().y, 100)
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
