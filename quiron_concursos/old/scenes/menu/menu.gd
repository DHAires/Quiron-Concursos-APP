extends Node

@onready var _music_background: AudioStreamPlayer = %MusicBackground

# @onready var _players_online: Label = %PlayersOnline

@onready var _play_button: Button = %PlayButton
@onready var _exit_button: Button = %ExitButton

func _ready() -> void:
	# WebSocket.server_info.connect(func(data: Dictionary) -> void:
		# _players_online.text = "%d Online" % int(data.playersOnline)
	# )
	
	# WebSocket.send_message("SERVER_INFO", {})
	
	TransitionScreen.fade_out()

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit_game"):
		_button_click()
		
		get_tree().quit()

func _button_click() -> void:
	_music_background.stop()
	
	_play_button.disabled = true
	_exit_button.disabled = true

func _on_play_button_pressed() -> void:
	_button_click()
	
	TransitionScreen.fade_in("uid://b7hl3hfnnx6sn")

func _on_exit_button_pressed() -> void:
	_button_click()
	
	get_tree().quit()
