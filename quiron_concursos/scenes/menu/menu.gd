extends Node

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_play_button_pressed() -> void:
	TransitionScreen.fade_in("uid://brwx4r1b1in5b")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
