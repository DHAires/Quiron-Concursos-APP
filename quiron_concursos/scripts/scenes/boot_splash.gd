extends Control

@onready var _video_stream_player: VideoStreamPlayer = $VideoStreamPlayer
@onready var _skip_button: Button = $SkipButton

func _ready() -> void:
	TransitionScreen.fade_out()
	_video_stream_player.play()

func _on_video_stream_player_finished() -> void:
	TransitionScreen.fade_in(Constants.Scenes.AUTH)

func _on_skip_button_pressed() -> void:
	_skip_button.disabled = true
	_video_stream_player.stop()
	
	TransitionScreen.fade_in(Constants.Scenes.AUTH)
