extends Button

@onready var HTTP: HTTPRequest = $UpdateHTTP
@onready var dialog: ConfirmationDialog = $OutdatedDialog
@onready var up_to_date: ConfirmationDialog = $UpToDate
@onready var not_connected: ConfirmationDialog = $NotConnected

func _on_pressed() -> void:
	## Runs GitHub request, gets a JSON with the release details
	
	HTTP.request_completed.connect(_on_request_completed)
	HTTP.request("https://api.github.com/repos/Tobyleronee/Pixie/releases/latest")
	
func _on_request_completed(result, response_code, headers, body):
	## Gets release details
	var json = JSON.parse_string(body.get_string_from_utf8())
	var VersionName
	if json:
		VersionName = json["name"]
		## If the internal version isn't the same as the latest GitHub release,
		## It shows the OutdatedDialog popup. This prompts the user to
		## update their installation.
		if ProjectSettings.get_setting("application/config/version") not in VersionName:
			print("Outdated")
			dialog.dialog_text += "\n Current Version: " + ProjectSettings.get_setting("application/config/version") + " Update: " + VersionName
			dialog.show()
		else:
			print("Up-to-date!")
			up_to_date.show()
	else:
		not_connected.show()

## Opens GitHub to update project.
func _on_outdated_dialog_confirmed() -> void:
	OS.shell_open("https://github.com/Rayyvven/Pixie/releases/latest")

## Runs the check again, just in case it fails
func _on_up_to_date_canceled() -> void:
	_on_pressed()
