extends Node

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_play_button_pressed() -> void:
	TransitionScreen.fade_in("uid://cgecbmcq1yx24")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
