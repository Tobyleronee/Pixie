extends RichTextLabel
@onready var debug_menu: Window = $".."

func _process(delta: float) -> void:
	text = "Debug Menu \n
	---\nGame Version: " + str(ProjectSettings.get_setting("application/config/version")) + "\n
	FPS: " + str(Engine.get_frames_per_second()) + "\n
	Mouse Position: " + str(get_global_mouse_position()) + "\n
	Current Scene: " + str(get_tree().current_scene.name) + "\n
	Delta: " + str(delta) + "\n
	OS: " + OS.get_name() + "\n
	Scene History: " + str(Load.SceneHistory) + "\n
	MUSIC QUEUE: " + str(MenuMusic.QUEUE) + "\n
	Is Playing:" + str(MenuMusic.IS_PLAYING) + "\n
	Hidden Options: " + str(Options.GetOption("Hidden", "Version"))

func _on_debug_menu_close_requested() -> void:
	debug_menu.queue_free()
