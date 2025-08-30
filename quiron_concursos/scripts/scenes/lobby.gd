extends Control

@onready var _music_background: AudioStreamPlayer = $MusicBackground

@onready var _display_chat: RichTextLabel = $CustomBackground/HBoxContainer/Chat/MarginContainer/ChatContainer/DisplayChat
@onready var _chat_input_text: LineEdit = $CustomBackground/HBoxContainer/Chat/MarginContainer/ChatContainer/HBoxContainer/ChatInputText

@onready var _ping_ms_label: Label = $CustomBackground/HBoxContainer/LobbyContainer/MarginContainer/PingMSLabel
@onready var _players_online_label: Label = $CustomBackground/HBoxContainer/LobbyContainer/MarginContainer/PlayersOnlineLabel

@onready var _matchmaking_modal: Control = $MatchmakingModal

@onready var _disconnected_modal: Control = $DisconnectedModal
@onready var _reconnect_button: Button = $DisconnectedModal/VBoxContainer/ReconnectButton

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit_game"):
		get_tree().quit()

func _ready() -> void:
	WebSocket.disconnected_event.connect(func() -> void:
		_disconnected_modal.visible = true
	)
	
	WebSocket.ping_ms_event.connect(func(ping_ms: int) -> void:
		var color: Color
		
		if ping_ms > 999:
			ping_ms = 999
		
		if ping_ms <= 100:
			color = Color("green")
		elif ping_ms <= 200:
			color = Color("yellow")
		else:
			color = Color("red")
		
		_ping_ms_label.add_theme_color_override("font_color", color)
		_ping_ms_label.text = "%dms" % ping_ms
	)
	
	WebSocket.server_info_event.connect(func(data: Dictionary) -> void:
		_players_online_label.text = "%d Online" % int(data.playersOnline)
	)
	
	WebSocket.chat_global_event.connect(func(data: Dictionary) -> void:
		var username: String
		var message: String = "%s" % data.message
		
		if WebSocket.player_username == data.username:
			username = "[color=green][b]%s[/b][/color]" % (data.username + ":")
		else:
			username = "[color=yellow][b]%s[/b][/color]" % (data.username + ":")
		
		_display_chat.append_text("%s %s\n" % [username, message])
		_display_chat.scroll_to_line(_display_chat.get_line_count() - 1)
	)
	
	WebSocket.game_event.connect(func(data: Dictionary) -> void:
		if data.event == "GAME_CREATED":
			_music_background.stop()
			
			TransitionScreen.fade_in(Constants.Scenes.GAME)
	)
	
	WebSocket.send_message("SERVER_INFO_EVENT", {})
	
	_music_background.play()
	
	TransitionScreen.fade_out()

func _send_message_by_chat() -> void:
	if _chat_input_text.text.length() >= 3:
		var chat_global_event_dto: Dictionary = {
			"username": "",
			"message": _chat_input_text.text,
			"timestamp": ""
		}
		
		WebSocket.send_message("CHAT_GLOBAL_EVENT", chat_global_event_dto)
		
		_chat_input_text.text = ""

func _on_chat_input_text_text_submitted(_new_text: String) -> void:
	_send_message_by_chat()

func _on_send_chat_button_pressed() -> void:
	_send_message_by_chat()

func _on_reconnect_button_pressed() -> void:
	_reconnect_button.disabled = true
	_music_background.stop()
	
	TransitionScreen.fade_in(Constants.Scenes.AUTH)

func _on_play_button_pressed() -> void:
	_matchmaking_modal.visible = true
	
	var matchmaking_event_dto: Dictionary = {
		"join": true
	}
	
	WebSocket.send_message("MATCHMAKING_EVENT", matchmaking_event_dto)

func _on_matchmaking_cancel_button_pressed() -> void:
	_matchmaking_modal.visible = false
	
	var matchmaking_event_dto: Dictionary = {
		"join": false
	}
	
	WebSocket.send_message("MATCHMAKING_EVENT", matchmaking_event_dto)
