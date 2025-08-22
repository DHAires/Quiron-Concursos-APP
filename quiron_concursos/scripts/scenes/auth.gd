extends Control

@onready var _http_request: HTTPRequest = $HTTPRequest
@onready var _login_button: Button = $CustomBackground/MarginContainer/LoginButton
@onready var _modal_error: Control = $CustomBackground/MarginContainer/ModalError

func _ready() -> void:
	TransitionScreen.fade_out()

func _on_http_request_request_completed(_result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	if response_code == 200:
		var json: Dictionary = JSON.parse_string(body.get_string_from_utf8())
		
		WebSocket.player_username = json["username"]
		WebSocket.connect_server(json["ticketToken"])
		
		TransitionScreen.fade_in(Constants.Scenes.LOBBY)
	else:
		_modal_error.visible = true

func _on_login_button_pressed() -> void:
	_login_button.disabled = true
	
	var url: String = "%s/auth/ticket-anonymous" % [Constants.SERVER_BASE_URL_API]
	var headers: Array[String] = ["Content-Type: application/json"]
	
	_http_request.request(url, headers, HTTPClient.METHOD_GET)

func _on_close_modal_button_pressed() -> void:
	_login_button.disabled = false
	_modal_error.visible = false
