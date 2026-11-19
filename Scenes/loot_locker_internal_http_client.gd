extends LootLockerInternal_HTTPClient


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var guestLoginResponse = await LL_Authentication.GuestSession.new(playerIdentifier).send()
	if(!guesLoginResponse.success) :
		printerr("Guest login failed with reason: " + guestLoginResponse.error_data.to_string())
		return
	print("Guest user was successfully signed in to LootLocker")
