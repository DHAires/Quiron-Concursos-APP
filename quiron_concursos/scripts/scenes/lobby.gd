extends Control

@onready var _ping_ms_label: Label = $CustomBackground/HBoxContainer/LobbyContainer/MarginContainer/PingMSLabel
@onready var _players_online_label: Label = $CustomBackground/HBoxContainer/LobbyContainer/MarginContainer/PlayersOnlineLabel

func _ready() -> void:
	WebSocket.ping_ms_event.connect(func(ping_ms: int) -> void:
		var color: Color
		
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
	
	WebSocket.send_message("SERVER_INFO_EVENT", {})
	
	TransitionScreen.fade_out()
