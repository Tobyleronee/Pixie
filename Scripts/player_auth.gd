extends Control
@onready var email: LineEdit = $CanvasLayer/Panel/VBoxContainer/Email
@onready var Psw: LineEdit = $CanvasLayer/Panel/VBoxContainer/Pass



func sign_up(user_mail: String, user_pwd: String):
	Supabase.auth.connect("signed_up", _on_signed_up)
	Supabase.auth.sign_up(user_mail, user_pwd)


func sign_in(user_mail: String, user_pwd: String):
	Supabase.auth.connect("signed_in", _on_signed_in)
	Supabase.auth.sign_in(user_mail, user_pwd)
func _on_signed_in(user : SupabaseUser):
	print("Successfully signed as ", user)

func _on_signed_up(user: SupabaseUser):
	print("omg no way")

func _on_sign_up_pressed() -> void:
	print("signing up...")
	sign_up(email.text, Psw.text)
