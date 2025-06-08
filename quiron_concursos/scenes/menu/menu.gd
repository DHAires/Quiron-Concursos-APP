extends Node

@onready var _play_button: Button = %PlayButton
@onready var _exit_button: Button = %ExitButton

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_play_button_pressed() -> void:
	_play_button.disabled = true
	_exit_button.disabled = true
	
	TransitionScreen.fade_in("uid://b7hl3hfnnx6sn")

func _on_exit_button_pressed() -> void:
	_play_button.disabled = true
	_exit_button.disabled = true
	
	get_tree().quit()
