class_name Game extends Node

@export_group("Info")
@export var _tiers: Array[String]

@onready var _music_background: AudioStreamPlayer = %MusicBackground
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

@onready var _old_tier_label: Label = %OldTierLabel
@onready var _new_tier_label: Label = %NewTierLabel

@onready var _main_menu_button: Button = %MainMenuButton

@onready var _pause_background: ColorRect = %PauseBackground

@onready var _resume_button: Button = %ResumeButton
@onready var _pause_main_menu_button: Button = %PauseMainMenuButton
@onready var _exit_button: Button = %ExitButton

@onready var _player: Player = %Player

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_pause_background.visible = not _pause_background.visible

func _ready() -> void:
	QuizTrigger.load_questions()
	
	_player.set_tier(-1, _tiers[0])
	print("Player ID")
	_player.id = "AAAA"
	
	TransitionScreen.fade_out()

func on_terrain_check_race_body_entered(player: Player) -> void:
	if player.get_tier() + 1 < _tiers.size():
		var new_tier: int = player.get_tier() + 1
		
		player.set_tier(new_tier, _tiers[new_tier])
		
		if new_tier > 0:
			_old_tier_label.text = _tiers[new_tier - 1]
			_new_tier_label.text = _tiers[new_tier]
			
			_animation_player.play("tier_up")
	elif player.get_tier() > 0:
		player.change_state(Player.State.VICTORY)
		_animation_player.play("congratulations")

func _start_race() -> void:
	_player.change_state(Player.State.SPRINT)

func _on_main_menu_button_pressed() -> void:
	_music_background.stop()
	_main_menu_button.disabled = true
	
	TransitionScreen.fade_in("uid://bv4ms2osfdvna")

func _on_resume_button_pressed() -> void:
	_pause_background.visible = false

func _on_pause_main_menu_button_pressed() -> void:
	_music_background.stop()
	
	_resume_button.disabled = true
	_pause_main_menu_button.disabled = true
	_exit_button.disabled = true
	
	TransitionScreen.fade_in("uid://bv4ms2osfdvna")

func _on_exit_button_pressed() -> void:
	_resume_button.disabled = true
	_pause_main_menu_button.disabled = true
	_exit_button.disabled = true
	
	get_tree().quit()
