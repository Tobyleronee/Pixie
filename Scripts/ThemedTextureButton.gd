extends TextureButton
class_name ThemedTextureButton
@export_category("Scene Loading")
## Used only to load a scene on button press. 
@export var SceneToLoad: String
## Overlays the SceneToLoad variable on top of the already existing scene.
## Used in scenarios in which you do not want to switch scenes, but wish
## to show something useful. E.G: "res://Scenes/music_controller.tscn". 
## Requires the Canvas variable in order to work properly.
@export var OverlaySceneToLoad: bool = false
## For loading scenes, this disables the switch to the loading scene.
## Instead, it simply loads the scene and switches once entirely finished.
@export var Synchronous: bool = false
@export_category("Misc")
## The "Custom" bool overrides the SceneToLoad variable. This
## is used for buttons that have a custom script (E.G: the
## track delete button)
@export var Custom: bool
## The "Options" bool simply allows you to specify if the
## button is an options button (does it open the options
## menu?)
@export var Options: bool
## When you press the back button, it'll load the last opened menu.
@export var Back: bool
## Required for options buttons and popups.
@export var Canvas: CanvasLayer
## If "Custom" is selected, this option will allow the user to open a link on button pressed.
## This is useful to remove the need for many custom scripts per button.
@export var OpenLink: String
@export_category("Popup")
## Does this button show a popup when it's pressed?
@export var ShowPopup: bool
## Popup header
@export var PopupText: String
## Popup body
@export var PopupBody: String
## Time in which the popup stays on screen.
@export var PopupTime: float = 5.0

var tween := Tween.new()


func _ready() -> void:
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)
	self.pressed.connect(on_pressed)
	self.button_down.connect(on_button_down)
	self.button_up.connect(on_button_up)

func on_button_down():
	tween.kill()
	var tween := get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.2).set_trans(Tween.TRANS_SPRING)
func on_button_up():
	tween.kill()
	var tween := get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.2).set_trans(Tween.TRANS_SPRING)

func on_pressed():
	if Options:
		var OptionsMenu = load("res://Scenes/options.tscn").instantiate()
		Canvas.add_child(OptionsMenu)
		print("Opening Options")
	elif ShowPopup:
		if Canvas:
			PopupGlobal.pop(PopupText, PopupBody, Canvas, PopupTime)
		else:
			print("Canvas cannot be left blank.")
	elif OpenLink:
		OS.shell_open(OpenLink)
	elif !Custom:
		if self.SceneToLoad:
			if !OverlaySceneToLoad:
				Load.LoadScene(self.SceneToLoad, self.Synchronous)
			else:
				var TODISPLAY = load(self.SceneToLoad).instantiate()
				Canvas.add_child(TODISPLAY)
		else:
			print("Can't load an empty scene!")

## Allows the back button on mice to change to the previous scene.
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		Load.Back()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Back"):
		print("Back!")
		Load.Back()

## Button effects, these are here to make it consistant.
func _on_mouse_entered() -> void:
	tween.kill()
	var tween := get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1.05, 1.05), .25).set_trans(Tween.TRANS_SPRING).set_ease(Tween.EASE_OUT)

func _on_mouse_exited() -> void:
	tween.kill()
	var tween := get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), .25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
