extends Node

var _is_dev: bool = true

var SERVER_BASE_URL_API: String:
	get:
		return "http://localhost:8080/api" if _is_dev else "https://server-qxtj.onrender.com/api"

var SERVER_BASE_URL_WS: String:
	get:
		return "ws://localhost:8080/ws" if _is_dev else "wss://server-qxtj.onrender.com/ws"

const Scenes: Dictionary = {
	AUTH = "uid://ddcfe7su2ou4u",
	LOBBY = "uid://3lo442a5yw8j",
	GAME = "uid://b7hl3hfnnx6sn"
}
