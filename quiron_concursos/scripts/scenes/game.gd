class_name Game extends Node

@export_group("Info")
@export var _tiers: Array[String]

@onready var _music_background: AudioStreamPlayer = %MusicBackground
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

@onready var _old_tier_label: Label = %OldTierLabel
@onready var _new_tier_label: Label = %NewTierLabel

@onready var _main_menu_button: Button = %MainMenuButton

@onready var _players_names_label: Label = $HUD/PlayersNamesLabel

@onready var _player: Player = %Player

@onready var _player2: Player = %Player2
@onready var _player3: Player = %Player3
@onready var _player4: Player = %Player4

func _ready() -> void:
	QuizTrigger.load_questions()
	
	_player.set_tier(-1, _tiers[0])
	
	TransitionScreen.fade_out()
	
	_player.username = WebSocket.player_username
	
	WebSocket.game_event.connect(func(data: Dictionary) -> void:
		if data.event == "GAME_START":
			_animation_player.play("start_race")
		elif data.event == "PLAYER_ACTION":
			if data.playerAction == "READY":
				var player_username: String = data.playerUsername
				
				if not _username_is_already_in_use(player_username):
					if _player2.username == "":
						_player2.username = player_username
					elif _player3.username == "":
						_player3.username = player_username
					elif _player4.username == "":
						_player4.username = player_username
				
				if _player.username != "" and _player2.username != "" and _player3.username != "" and _player4.username != "":
					pass
		
		_players_names_label.text = "%s\n%s\n%s\n%s" % [_player.username, _player2.username, _player3.username, _player4.username]
	)
	
	var game_event_dto: Dictionary = {
		"event": "PLAYER_ACTION",
		"playerUsername": WebSocket.player_username,
		"playerAction": "READY",
		"playerState": ""
	}
	
	WebSocket.send_message("GAME_EVENT", game_event_dto)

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

func _username_is_already_in_use(username: String) -> bool:
	if _player.username == username:
		return true
	if _player2.username == username:
		return true
	if _player3.username == username:
		return true
	if _player4.username == username:
		return true
	
	return false

func _start_race() -> void:
	_player.change_state(Player.State.SPRINT)
	
	$Players/Player2.change_state(Player.State.SPRINT)
	$Players/Player3.change_state(Player.State.SPRINT)
	$Players/Player4.change_state(Player.State.SPRINT)

func _on_main_menu_button_pressed() -> void:
	_music_background.stop()
	_main_menu_button.disabled = true
	
	TransitionScreen.fade_in(Constants.Scenes.LOBBY)
