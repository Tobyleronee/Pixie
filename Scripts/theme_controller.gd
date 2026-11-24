extends Node

func get_all_children(in_node, array := []):
	array.push_back(in_node)
	for child in in_node.get_children():
		array = get_all_children(child, array)
	return array


func _ready() -> void:
	var Options = ConfigFile.new()
	var err = Options.load("user://options.cfg")
	if Options.get_value("Global", "DarkTheme"):
		print("Dark Theme Selected, changing themes!")
		for child in get_all_children(get_tree().get_root()):
			if "theme" in child:
				
				child.theme = preload("uid://ci4m1n4fcr547")
	elif Options.get_value("Global", "UseCustomTheme"):
		"Custom theme selected, changing themes!"
		for child in get_all_children(get_tree().get_root()):
			if "theme" in child:
				child.theme = load(Options.get_value("Global", "CustomTheme"))
