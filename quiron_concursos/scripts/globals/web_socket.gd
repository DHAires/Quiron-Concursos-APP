extends Node

signal ping_ms_event(ping_ms: int)

signal server_info_event(data: Dictionary)
signal chat_global_event(data: Dictionary)
signal matchmaking_event(data: Dictionary)
signal game_event(data: Dictionary)

signal error_event(message: String)
signal unknown_type_event(message: String)
signal disconnected_event()

@onready var _ping_pong_timer: Timer = $PingPongTimer

var player_username: String = ""

var _last_ping_time: int
var _last_pong_time: int

var _socket: WebSocketPeer

func _ready() -> void:
	_last_ping_time = 0
	_last_pong_time = 0
	
	_socket = null

func _process(_delta: float) -> void:
	if _socket != null:
		_socket.poll()
		
		match _socket.get_ready_state():
			WebSocketPeer.STATE_OPEN:
				if _ping_pong_timer.is_stopped():
					_ping_pong_timer.start()
				
				while _socket.get_available_packet_count():
					_handle_message(_socket.get_packet().get_string_from_utf8())
			WebSocketPeer.STATE_CLOSED:
				_handle_disconnection()

func connect_server(ticket_token: String) -> void:
	if _socket == null:
		_last_ping_time = Time.get_ticks_msec()
		_last_pong_time = _last_ping_time
		
		_socket = WebSocketPeer.new()
		_socket.connect_to_url("%s?ticket=%s" % [Constants.SERVER_BASE_URL_WS, ticket_token])

func send_message(event: String, data: Dictionary) -> void:
	if _socket != null and _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
		var message: Dictionary = {
			"event": event,
			"data": data
		}
		
		var json_string: String = JSON.stringify(message)
		
		_socket.send_text(json_string)

func _handle_message(json_string: String) -> void:
	var parsed_result: Variant = JSON.parse_string(json_string)
	
	if parsed_result != null:
		var message: Dictionary = parsed_result as Dictionary
		
		match message.event:
			"PING_PONG_EVENT":
				_last_pong_time = Time.get_ticks_msec()
				
				if _last_ping_time > 0:
					var ping_ms: int = _last_pong_time - _last_ping_time
					ping_ms_event.emit(ping_ms)
			"SERVER_INFO_EVENT":
				server_info_event.emit(message.data)
			"CHAT_GLOBAL_EVENT":
				chat_global_event.emit(message.data)
			"MATCHMAKING_EVENT":
				matchmaking_event.emit(message.data)
			"GAME_EVENT":
				game_event.emit(message.data)
			"ERROR":
				error_event.emit(message.data)
			_:
				unknown_type_event.emit(message.event)

func _handle_disconnection() -> void:
	if _socket != null:
		_socket.close()
	
	_socket = null
	
	disconnected_event.emit()

func _on_ping_pong_timer_timeout() -> void:
	if _socket != null and _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
		var current_time: int = Time.get_ticks_msec()
		var delta: int = current_time - _last_pong_time
		
		if delta < 10000:
			_last_ping_time = current_time
			send_message("PING_PONG_EVENT", { "message": "ping" })
		else:
			print("_handle_disconnection: " + WebSocket.player_username)
			_handle_disconnection()
