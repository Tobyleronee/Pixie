extends Panel


func _ready() -> void:
	
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if err != 0: print("err:", err)

	## Make sure to change the values without sending signals!
	## .set_pressed_no_signal() is super helpful.
	$OptionsVBox/MusicVolumeHBox/MusicVolume.value = Options.get_value("Global", "MusicVolume")
	$OptionsVBox/SFXVolumeHBox/SFXVolume.value = Options.get_value("Global", "SFXVolume")
	$OptionsVBox/VideoOptionsHbox/MaxFramerate.text = str(Options.get_value("Global", "Framerate"))
	$OptionsVBox/VideoOptionsHbox/VsyncSel.selected = Options.get_value("Global", "Vsync")
	$OptionsVBox/VideoOptionsHbox/Window.selected = Options.get_value("Global", "Window")
	$OptionsVBox/VideoOptionsHbox/Graphics.selected = Options.get_value("Global", "Graphics")
	$OptionsVBox/EditorHbox/FollowSyncBar.set_pressed_no_signal(Options.get_value("Editor", "FollowSyncBar"))
	$OptionsVBox/EditorHbox/SmoothDrag.set_pressed_no_signal(Options.get_value("Editor", "SmoothDrag"))
	$OptionsVBox/EditorHbox2/SnapY.set_pressed_no_signal(Options.get_value("Editor", "SnapY"))
	$OptionsVBox/EditorHbox/SnapX.set_pressed_no_signal(Options.get_value("Editor", "SnapX"))
	$OptionsVBox/EditorHbox2/ScrollStrength.text = str(Options.get_value("Editor", "ScrollStrength"))
	$OptionsVBox/EditorHbox2/BackgroundBlur.value = Options.get_value("Editor", "BackgroundBlur")
	$OptionsVBox/ExperimentalHBox/SnapBPM.set_pressed_no_signal(Options.get_value("Editor", "SnapBPM"))
	$OptionsVBox/ExperimentalHBox/UpdatedRowCalculation.set_pressed_no_signal(Options.get_value("Editor", "UpdatedRowCalculation"))
	$OptionsVBox/RandHbox/DisableSplash.set_pressed_no_signal(Options.get_value("Global", "DisableSplash"))
	$OptionsVBox/RandHbox/DisableBGParticle.set_pressed_no_signal(Options.get_value("Global", "DisableBGParticles"))
	$OptionsVBox/EditorHbox3/LegacyEditor.set_pressed_no_signal(Options.get_value("Editor", "LegacyEditor"))
	$"OptionsVBox/VideoOptionsHbox2/Dark Theme".set_pressed_no_signal(Options.get_value("Global", "DarkTheme"))
	$OptionsVBox/AudioExtrasHbox/MenuMusic.set_pressed_no_signal(Options.get_value("Global", "MenuMusic"))
	$OptionsVBox/VideoOptionsHbox2/CustomTheme.set_pressed_no_signal(Options.get_value("Global", "UseCustomTheme"))
	$OptionsVBox/EditorHbox2/PressToScroll.set_pressed_no_signal(Options.get_value("Editor", "PressToScroll"))
func _on_button_pressed() -> void:
	Options.ApplyOptions()
	if get_tree().current_scene.name != "TrackEditor":
		Load.Refresh()
	else:
		PopupGlobal.pop("Reload Needed", "The editor may need to be reloaded in order for changes to take effect.", get_canvas_layer_node(), 2)
		get_parent().queue_free()
