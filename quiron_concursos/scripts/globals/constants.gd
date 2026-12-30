extends Node

var _is_dev: bool = OS.has_feature("editor")

const _PROD_SERVER_IP: String = "177.71.130.20"

var SERVER_BASE_URL_API: String:
	get:
		return "http://localhost:8080/api" if _is_dev else "http://%s:8080/api" % _PROD_SERVER_IP

var SERVER_BASE_URL_WS: String:
	get:
		return "ws://localhost:8080/ws" if _is_dev else "ws://%s:8080/ws" % _PROD_SERVER_IP

const Scenes: Dictionary = {
	AUTH = "uid://ddcfe7su2ou4u",
	LOBBY = "uid://3lo442a5yw8j",
	GAME = "uid://b7hl3hfnnx6sn"
}
