extends Control
@export var scene_loading = false
@onready var loading_blur: ColorRect = $CanvasLayer/LoadingBlur
@export var SceneHistory: Array[String]
@export var progress: Array
@onready var loading_label: Label = $CanvasLayer/LoadingLabel
var time_elapsed = 0.0
var scene_to_be_loaded = ""
var Path = ""
@export var LoadingText = "Loading..."
func LoadScene(PathToScene: String, Synchronous = false, Text = "Loading...") -> void:
	if get_tree().current_scene.scene_file_path != "res://Scenes/boot_screen.tscn":
		SceneHistory.append(get_tree().current_scene.scene_file_path)
	## Just a QOL feature, allows track loading to have custom loading
	## text and whatnot.
	Load.LoadingText = Text
	if not Synchronous:
		## Setting Synchronous to true disables the loading screen entirely.
		## Simply a QOL, have yet to find a use for it yet lmao.
		get_tree().change_scene_to_file("res://Scenes/loading_screen.tscn")
	Path = PathToScene
	time_elapsed = Time.get_ticks_msec()
	ResourceLoader.load_threaded_request(Path)
	scene_loading = true

func Refresh() -> void: ## Very simple script that may be useful for debugging
	var SceneToReload = get_tree().current_scene.scene_file_path
	LoadScene(SceneToReload)
func Back() -> void:
	if SceneHistory.size() > 0:
		Load.LoadScene(SceneHistory[0])
		SceneHistory.erase(0)
	else:
		Load.LoadScene("res://Scenes/home_page.tscn")
func _process(delta: float) -> void:
	if scene_loading:
		progress = []
		var status = ResourceLoader.load_threaded_get_status(Path, progress)

		if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
			scene_to_be_loaded = ResourceLoader.load_threaded_get(Path)
			print_rich("[color=pink]Loading Progress: %s" % (progress[0]*100))
			time_elapsed = Time.get_ticks_msec() - time_elapsed
			#print(time_elapsed)
			scene_loading = false
			get_tree().change_scene_to_packed(scene_to_be_loaded)


func _on_return_home_pressed() -> void:
	### This is a fail safe! If the path doesn't exist, or
	### an error occurs when loading, this will allow the user
	### to return home.
	get_tree().change_scene_to_file("res://Scenes/home_page.tscn")
