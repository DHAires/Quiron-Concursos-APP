extends Node

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://cgecbmcq1yx24")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
