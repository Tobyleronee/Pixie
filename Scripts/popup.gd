extends Control
@onready var panel: Panel = $Panel
@onready var blur: ColorRect = $Panel/Blur
@onready var content: Label = $Panel/Content
@onready var header: Label = $Panel/Header

@export var Header: String = "Header"
@export var Content: String = "Content"

func pop(TEXT: String, CONTENT: String, CANVAS: CanvasLayer, TIME: float = 5):
	
	var POPUP = load("res://Scenes/popup.tscn").instantiate()
	CANVAS.add_child(POPUP)
	print("Time To Stay: ", str(TIME))
	POPUP.ShowPopup(TEXT, CONTENT, TIME)
	CANVAS.move_child(POPUP, 0)

func ShowPopup(TEXT: String, CONTENT: String, TIME: float):
	header.text = TEXT
	content.text = CONTENT
	panel.scale = Vector2(0.2, 0.2)
	var tween := get_tree().create_tween()
	panel.modulate.a = 0
	tween.tween_property(panel, "scale", Vector2(1, 1), 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.parallel().tween_property(panel, "modulate:a", 1, 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	#tween.parallel().tween_method(set_shader_value, 2, 0, 1).set_trans(Tween.TRANS_QUART)
	await get_tree().create_timer(TIME).timeout
	tween = get_tree().create_tween()
	tween.tween_property(panel, "scale", Vector2(0, 0), 1).set_trans(Tween.TRANS_QUART)
	tween.parallel().tween_property(panel, "modulate:a", 0, 1).set_trans(Tween.TRANS_QUART)
	await tween.finished
	queue_free()
	#tween.parallel().tween_method(set_shader_value, 0, 2, 1).set_trans(Tween.TRANS_QUART)
func set_shader_value(value: float):
	blur.material.set_shader_parameter("blur_amount", value)
