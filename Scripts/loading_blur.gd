extends ColorRect
### Unfortunately this might have to be the only way...
@onready var loading_label: Label = $"../LoadingLabel"
@onready var loading_screen: Control = $"../.."

func _process(delta: float) -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "size", Vector2(self.size.x, 1920 * Load.progress[0]), .1)


func _ready() -> void:
	loading_label.text = Load.LoadingText
