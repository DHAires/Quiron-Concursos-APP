extends Node

@onready var _play_button: Button = %PlayButton
@onready var _exit_button: Button = %ExitButton

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_play_button_pressed() -> void:
	_play_button.disabled = true
	_exit_button.disabled = true
	
	TransitionScreen.fade_in("uid://brwx4r1b1in5b")

func _on_exit_button_pressed() -> void:
	_play_button.disabled = true
	_exit_button.disabled = true
	
	get_tree().quit()
