extends Node

var _is_dev: bool = true

var SERVER_BASE_URL_API: String:
	get:
		return "http://localhost:8080/api/v1" if _is_dev else "http://localhost:8080/api/v1" 

var SERVER_BASE_URL_WS: String:
	get:
		return "ws://localhost:8080/ws" if _is_dev else "ws://localhost:8080/ws" 

const Scenes: Dictionary = {
	AUTH = "uid://ddcfe7su2ou4u",
	LOBBY = "uid://3lo442a5yw8j"
}
