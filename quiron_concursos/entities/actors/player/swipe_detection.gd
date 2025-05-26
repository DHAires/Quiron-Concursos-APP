extends Node2D

signal swipe_horizontal_up
signal swipe_horizontal_down

var _length: int = 50
var _start_position: Vector2 = Vector2.ZERO
var _current_position: Vector2 = Vector2.ZERO
var _swiping: bool = false
var _threshold: int = 50

func _process(_delta: float) -> void:
	_swipe_detection()

func _swipe_detection() -> void:
	if Input.is_action_just_pressed("touch"):
		if not _swiping:
			_swiping = true
			_start_position = get_global_mouse_position()
	
	if Input.is_action_pressed("touch"):
		if _swiping:
			_current_position = get_global_mouse_position()
			
			if _start_position.distance_to(_current_position) >= _length:
				if abs(_start_position.x - _current_position.x) <= _threshold:
					_swiping = false
					
					if _start_position.y > _current_position.y:
						swipe_horizontal_up.emit()
					else:
						swipe_horizontal_down.emit()
	else:
		_swiping = false
