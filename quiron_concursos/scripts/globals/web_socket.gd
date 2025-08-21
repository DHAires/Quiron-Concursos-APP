extends Node

signal ping_ms_event(ping_ms: int)

signal server_info_event(data: Dictionary)
signal chat_event(data: Dictionary)

signal error_event(message: String)
signal unknown_type_event(message: String)
signal disconnected_event()

@onready var _ping_pong_timer: Timer = $PingPongTimer

var _is_connected: bool = false

var _last_ping_time: int = 0
var _last_pong_time: int = 0

var _socket: WebSocketPeer

func _ready() -> void:
	_is_connected = false
	
	_last_ping_time = 0
	_last_pong_time = 0
	
	_socket = WebSocketPeer.new()

func _process(_delta: float) -> void:
	if _is_connected:
		_socket.poll()
		
		if _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
			while _socket.get_available_packet_count():
				_handle_message(_socket.get_packet().get_string_from_utf8())

func connect_server(ticket_token: String) -> void:
	if not _is_connected:
		_is_connected = true
		
		_last_ping_time = Time.get_ticks_msec()
		_last_pong_time = Time.get_ticks_msec()
		
		_socket.connect_to_url("%s?ticket=%s" % [Constants.SERVER_BASE_URL_WS, ticket_token])
		
		_ping_pong_timer.stop()
		_ping_pong_timer.start()

func send_message(event: String, data: Dictionary) -> void:
	if _is_connected:
		if _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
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
			"CHAT_EVENT":
				chat_event.emit(message.data)
			"ERROR":
				error_event.emit(message.data)
			_:
				unknown_type_event.emit(message.event)

func _on_ping_pong_timer_timeout() -> void:
	var current_time: int = Time.get_ticks_msec()
	var delta: int = current_time - _last_pong_time
	
	if delta < 10000:
		_last_ping_time = current_time
		send_message("PING_PONG_EVENT", { "message": "ping" })
		_ping_pong_timer.stop()
		_ping_pong_timer.start()
	else:
		_is_connected = false
		
		_last_ping_time = 0
		_last_pong_time = 0
		
		if _socket.get_ready_state() != WebSocketPeer.STATE_CLOSED:
			_socket.close()
		
		_socket = WebSocketPeer.new()
		
		disconnected_event.emit()
