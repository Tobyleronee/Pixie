extends Control
### This will be essentially the new main options script, rather than having multiple scripts
### on a per-button basis. Cheers
@onready var changelog: Panel = %Changelog
@export var TotalOptions: int = 23
@export var Pages = [%GlobalOptionsPanel, %KeybindOptionsPanel]
@export var Page: int = 0
func SaveToOptions(Category: String, Option: String, Value):
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	Options.set_value(Category, Option, Value)
	Options.save("user://options.cfg")
	print_rich("[color=green]Updated CFG with ", Category, " ",  Option, " ", Value)

func ResetCFG():
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	print("Resetting Values in CFG...")
	Options.set_value("Global", "MusicVolume", 0)
	Options.set_value("Global", "DisableSplash", false)
	Options.set_value("Global", "DisableBGParticles", false)
	Options.set_value("Global", "SFXVolume", 0)
	Options.set_value("Global", "OutputDevice", 0)
	Options.set_value("Global", "AudioDelay", 0)
	Options.set_value("Global", "Framerate", 0)
	Options.set_value("Global", "Vsync", 0)
	Options.set_value("Global", "Window", 0)
	Options.set_value("Global", "Graphics", 0)
	Options.set_value("Global", "DarkTheme", false)
	Options.set_value("Global", "MenuMusic", true)
	Options.set_value("Global", "CustomTheme", null)
	Options.set_value("Global", "UseCustomTheme", false)
	Options.set_value("Editor", "FollowSyncBar", false)
	Options.set_value("Editor", "SmoothDrag", true)
	Options.set_value("Editor", "SnapX", true)
	Options.set_value("Editor", "SnapY", true)
	Options.set_value("Editor", "SnapBPM", false)
	Options.set_value("Editor", "UpdatedRowCalculation", false)
	Options.set_value("Editor", "ScrollStrength", 50)
	Options.set_value("Editor", "PressToScroll", true)
	Options.set_value("Editor", "BackgroundBlur", 0)
	Options.set_value("Editor", "ShowTileIDs", false)
	Options.set_value("Editor", "LegacyEditor", false)
	Options.set_value("Editor", "RowSnapMode", false) ## false: area2d, true: mathematical
	Options.set_value("Hidden", "Version", ProjectSettings.get_setting("application/config/version"))
	Options.save("user://options.cfg")

func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err: ", err)
	print("Options Categories: ", len(Options.get_sections()))
	if Options.get_value("Hidden", "Version") !=  ProjectSettings.get_setting("application/config/version"):
		ResetCFG() ## Possibly temporary, may require rework in the future
	await get_tree().process_frame
	if true:
		var tween = create_tween()
		position = [Vector2(-2000, 0), Vector2(2000, 0), Vector2(0, 2000), Vector2(0, -2000)].pick_random()
		modulate.a = 0
		var trans = [Tween.TRANS_BACK, Tween.TRANS_BOUNCE, Tween.TRANS_CIRC, Tween.TRANS_CUBIC, Tween.TRANS_ELASTIC, Tween.TRANS_EXPO, Tween.TRANS_LINEAR, Tween.TRANS_QUAD, Tween.TRANS_QUART, Tween.TRANS_QUINT, Tween.TRANS_SINE, Tween.TRANS_SPRING]
		tween.tween_property(self, "position", Vector2.ZERO, .2).set_trans(trans.pick_random())
		tween.parallel().tween_property(self, "modulate:a", 1, .2)
		await tween.finished
		tween.kill()
func _on_music_volume_value_changed(value: float) -> void:
	SaveToOptions("Global", "MusicVolume", value)

## Didn't want to make an additional script for just this so it's here lmao
func _on_git_hub_pressed() -> void:
	OS.shell_open("https://github.com/Rayyvven/Pixie/")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Escape"):
		if changelog.visible:
			changelog.hide()
		else:
			queue_free()

func _on_reset_options_pressed() -> void:
	Options.ResetOptions(3)
	if get_tree().current_scene.name != "TrackEditor":
		Load.Refresh()
	else:
		PopupGlobal.pop("Reload Needed", "The editor may need to be reloaded in order for changes to take effect.", get_canvas_layer_node(), 2)
		queue_free()


func _on_debug_info_pressed() -> void:
	var debug = load("res://Scenes/debug_menu.tscn").instantiate()
	get_tree().current_scene.add_child(debug)
	


func _on_disable_splash_toggled(toggled_on: bool) -> void:
	SaveToOptions("Global", "DisableSplash", toggled_on)


func _on_disable_bg_particle_toggled(toggled_on: bool) -> void:
	SaveToOptions("Global", "DisableBGParticles", toggled_on)


func _on_legacy_editor_toggled(toggled_on: bool) -> void:
	SaveToOptions("Editor", "LegacyEditor", toggled_on)


func _on_dark_theme_toggled(toggled_on: bool) -> void:
	SaveToOptions("Global", "DarkTheme", toggled_on)


func _on_custom_theme_toggled(toggled_on: bool) -> void:
	SaveToOptions("Global", "UseCustomTheme", toggled_on)


func _on_feedback_pressed() -> void:
	OS.shell_open("https://forms.gle/SDXzjRpS2v6SptcEA")


func _on_open_user_folder_pressed() -> void:
	OS.shell_open(OS.get_user_data_dir())


func _on_hide_pressed() -> void:
	%Credits.hide()


func _on_credits_pressed() -> void:
	%Credits.show()

func _switch_page(amount: int) -> void:
	get_node(self.Pages[self.Page]).hide()
	if self.Page < self.Pages.size():
		self.Page += 1
	elif self.Page < 0:
		self.Page = self.Pages.size()
	else:
		self.Page = 0
	get_node(self.Pages[self.Page]).show()
	
func _on_right_tab_pressed() -> void:
	_switch_page(1)

func _on_left_tab_pressed() -> void:
	_switch_page(-1)

func _on_tos_pressed() -> void:
	%TermsOfService.show()

func _on_tos_hide_pressed() -> void:
	%TermsOfService.hide()

func _on_devgenid_pressed() -> void:
	PopupGlobal.pop("GENERATED ID", Options.GenerateUniqueIdentifier(), get_canvas_layer_node())
	## I would like everyone to know that I (Tobylerone) discovered the function get_canvas_layer_node()
	## just now. I had no idea this function existed until now. This now means I should go back and update
	## the Popup.pop logic to use this function instead of taking an argument. Hooray!
	## UPDATE: I'm just a dumbass I think. I, in fact, cannot just replace the logic.


func _on_check_button_toggled(toggled_on: bool) -> void:
	Options.SetOption("Global", "MenuMusic", toggled_on)
	MenuMusic.Toggle(toggled_on, 0)


func _on_press_to_scroll_toggled(toggled_on: bool) -> void:
	Options.SetOption("Editor", "PressToScroll", toggled_on)
