extends CanvasLayer

@export var _show_fps: bool = false

@onready var _fps_label: Label = %FPSLabel

func _shortcut_input(event: InputEvent) -> void:
	if event.is_action_pressed("enable_fps"):
		_show_fps = not _show_fps
		_fps_label.visible = _show_fps

func _ready() -> void:
	_fps_label.visible = _show_fps

func _process(_delta: float) -> void:
	if _show_fps:
		_fps_label.text = "FPS: %d" % Engine.get_frames_per_second()
