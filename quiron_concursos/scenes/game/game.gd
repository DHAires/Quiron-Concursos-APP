extends Node

@onready var _fps_label: Label = %FPSLabel

func _ready() -> void:
	TransitionScreen.fade_out()

func _process(_delta: float) -> void:
	_fps_label.text = "FPS: %d" % Engine.get_frames_per_second()
