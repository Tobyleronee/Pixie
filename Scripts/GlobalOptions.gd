extends Node

const OptionsPath = "user://options.cfg"

var DefaultGlobalOptions = {
	"MusicVolume": 0,
	"SFXVolume": 0,
	"MenuMusic": false,
	"DisableSplash": false,
	"DisableBGParticles": false,
	"OutputDevice": 0,
	"AudioDelay": 0,
	"Framerate": 0,
	"Vsync": 0,
	"Window": 0,
	"Graphics": 0,
	"DarkTheme": false,
	"CustomTheme": null,
	"UseCustomTheme": false
}
var DefaultEditorOptions = {
	"FollowSyncBar": false,
	"SmoothDrag": true,
	"SnapX": true,
	"SnapY": true, ## Will have a changable value at some point
	"SnapBPM": false,
	"UpdatedRowCalculation": false,
	"ScrollStrength": 50,
	"BackgroundBlur": 0,
	"ShowTileIDs": false,
	"LegacyEditor": false,
	"RowSnapMode": false ## false: area2d, true: mathematical
}

var DefaultHiddenOptions = {
	"Version": ProjectSettings.get_setting("application/config/version"),
	"FirstLaunch": true,
	"UniqueIdentifier": "", ## UniqueIdentifier will be a string of specific
	"Dev": false		    ## details about the user. None of this will be
							## personal information, rather it will all be
							## various things, such as their OS, date joined,
							## etc. May be tied to their account when user
							## accounts get created, however it won't be used
							## to login, post, etc, JUST as a way to identify
							## users without their account. 
}

func GenerateUniqueIdentifier():
	var ID = ""
	ID += OS.get_name().left(3)
	ID += str(Time.get_datetime_dict_from_system()["year"]).right(2)
	ID += str(GetOption("Hidden", "Version")).remove_chars(".")
	print(ID)
	return ID
	


func ResetOptions(OptionToReset: int):
	match OptionToReset:
		0:
			## Reset the Global Options.
			for item in DefaultGlobalOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultGlobalOptions.get(item))
				print("Reset Global Options.")
		1:
			## Reset the Editor Options.
			for item in DefaultEditorOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultEditorOptions.get(item))
				print("Reset Editor Options.")
		2:
			## Reset the Hidden Options.
			for item in DefaultHiddenOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultHiddenOptions.get(item))
				print("Reset Hidden Options.")
		3:
			## Reset All Options
			## Reset the Global Options.
			for item in DefaultGlobalOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultGlobalOptions.get(item))
			## Reset the Editor Options.
			for item in DefaultEditorOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultEditorOptions.get(item))
			## Reset the Hidden Options.
			for item in DefaultHiddenOptions.keys():
				print(item)
				SetOption("Global", "item", DefaultHiddenOptions.get(item))
			print("Reset All Options Values.")

func GetOption(Section: String, Value: String):
	var Options = ConfigFile.new()
	var err = Options.load(OptionsPath)
	if err != 0: print("err: ", err)
	return Options.get_value(Section, Value)

func SetOption(Section: String, Value: String, Set: Variant):
	var Options = ConfigFile.new()
	var err = Options.load(OptionsPath)
	if err != 0: print("err: ", err)
	Options.set_value(Section, Value, Set)
	Options.save(OptionsPath)

## Function to apply the various settings. Useful for getting options on 
## game launch, or when refreshing the Options Scene.
func ApplyOptions():
	var OptionsCFG = ConfigFile.new()
	var err = OptionsCFG.load(OptionsPath)
	if err != 0: print("err: ", err)
	## AUDIO
	AudioServer.set_bus_volume_db(3, OptionsCFG.get_value("Global", "MusicVolume"))
	AudioServer.set_bus_volume_db(2, OptionsCFG.get_value("Global", "SFXVolume"))
	## OUTPUT
	var Devices = []
	for device in AudioServer.get_output_device_list():
		Devices.append(device)
	AudioServer.output_device = Devices[OptionsCFG.get_value("Global", "OutputDevice")]
	## VSYNC
	var VsyncOpt = [DisplayServer.VSYNC_ENABLED, DisplayServer.VSYNC_DISABLED, DisplayServer.VSYNC_ADAPTIVE, DisplayServer.VSYNC_MAILBOX]
	DisplayServer.window_set_vsync_mode(VsyncOpt[OptionsCFG.get_value("Global", "Vsync")])
	## WINDOW
	DisplayServer.window_set_mode(OptionsCFG.get_value("Global", "Window"))
	## FRAMERATE
	Engine.max_fps = int(OptionsCFG.get_value("Global", "Framerate"))
	
