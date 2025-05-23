extends Node

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_play_button_pressed() -> void:
	TransitionScreen.fade_in("uid://b7hl3hfnnx6sn")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
