extends Node

signal server_info(data: Dictionary)
signal error(message: String)
signal unknown_type(message: String)

const _SERVER_URL: String = "ws://localhost:8080/ws"

var _socket: WebSocketPeer

func _ready() -> void:
	_socket = WebSocketPeer.new()
	_socket.connect_to_url(_SERVER_URL)

func _process(_delta: float) -> void:
	_socket.poll()
	
	if _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
		while _socket.get_available_packet_count():
			_handle_message(_socket.get_packet().get_string_from_utf8())

func _handle_message(json_string: String) -> void:
	var parsed_result: Variant = JSON.parse_string(json_string)
	
	if parsed_result != null:
		var message: Dictionary = parsed_result as Dictionary
		
		match message.type:
			"SERVER_INFO":
				server_info.emit(message.data)
			"ERROR":
				error.emit(message.data)
			_:
				unknown_type.emit(message.type)

func send_message(type: String, data: Dictionary) -> void:
	if _socket.get_ready_state() == WebSocketPeer.STATE_OPEN:
		var message: Dictionary = {
			"type": type,
			"data": data
		}
		
		var json_string: String = JSON.stringify(message)
		
		_socket.send_text(json_string)
