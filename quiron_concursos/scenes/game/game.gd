class_name Game extends Node

@export_group("Info")
@export var _tiers: Array[String]

@onready var _music_background: AudioStreamPlayer = %MusicBackground
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

@onready var _fps_label: Label = %FPSLabel

@onready var _old_tier_label: Label = %OldTierLabel
@onready var _new_tier_label: Label = %NewTierLabel

@onready var _main_menu_button: Button = %MainMenuButton

@onready var _player: Player = %Player

func _ready() -> void:
	_player.set_tier(-1, _tiers[0])
	
	TransitionScreen.fade_out()

func _process(_delta: float) -> void:
	_show_fps()

func on_terrain_check_race_body_entered(player: Player) -> void:
	if player.get_tier() + 1 < _tiers.size():
		var new_tier: int = player.get_tier() + 1
		
		player.set_tier(new_tier, _tiers[new_tier])
		
		if new_tier > 0:
			_old_tier_label.text = _tiers[new_tier - 1]
			_new_tier_label.text = _tiers[new_tier]
			
			_animation_player.play("tier_up")
	elif player.get_tier() > 0:
		player.change_state(Player.State.DANCE)
		_animation_player.play("congratulations")

func _start_race() -> void:
	_player.change_state(Player.State.SPRINT)

func _show_fps() -> void:
	_fps_label.text = "FPS: %d" % Engine.get_frames_per_second()

func _on_main_menu_button_pressed() -> void:
	_music_background.stop()
	_main_menu_button.disabled = true
	
	TransitionScreen.fade_in("uid://bv4ms2osfdvna")
