class_name Game extends Node

@export_group("Info")
@export var _tiers: Array[String]

@onready var _game_started_timer: Timer = $GameStartedTimer
@onready var _music_background: AudioStreamPlayer = %MusicBackground
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

@onready var _old_tier_label: Label = %OldTierLabel
@onready var _new_tier_label: Label = %NewTierLabel

@onready var _main_menu_button: Button = %MainMenuButton

@onready var _players_names_label: Label = $HUD/MarginContainer/PlayersNamesLabel

@onready var _congratulations_label: Label = $HUD/BackgroundCongratulations/VBoxContainer/CongratulationsLabel

@onready var _disconnected_modal: Control = $HUD/DisconnectedModal
@onready var _reconnect_button: Button = $HUD/DisconnectedModal/Background/VBoxContainer/ReconnectButton

@onready var _player: Player = %Player

@onready var _player2: Player = %Player2
@onready var _player3: Player = %Player3
@onready var _player4: Player = %Player4

var _game_started: bool

func _ready() -> void:
	_game_started = false
	
	QuizTrigger.load_questions()
	
	_player.set_tier(-1, _tiers[0])
	
	_player.username = WebSocket.player_username
	
	_player2.username = ""
	_player3.username = ""
	_player4.username = ""
	
	WebSocket.disconnected_event.connect(func() -> void:
		_disconnected_modal.visible = true
	)
	
	WebSocket.game_event.connect(func(data: Dictionary) -> void:
		if data.event == "GAME_START" and not _game_started:
			_game_started = true
			
			var usernames: PackedStringArray = data.playerUsername.split(";")
			var other_players: Array[String] = []
			
			for username: String in usernames:
				if username != _player.username:
					other_players.push_back(username)
			
			if other_players.size() >= 1:
				_player2.username = other_players[0]
			if other_players.size() >= 2:
				_player3.username = other_players[1]
			if other_players.size() >= 3:
				_player4.username = other_players[2]
			
			_animation_player.play("start_race")
		elif data.event == "PLAYER_ACTION":
			match data.playerAction:
				"IDLE":
					if data.playerUsername == _player2.username:
						_player2.change_state(Player.State.IDLE)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.change_state(Player.State.IDLE)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.change_state(Player.State.IDLE)
						_player4.position.z = data.playerPositionZ
				"RUN":
					if data.playerUsername == _player2.username:
						_player2.change_state(Player.State.RUN)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.change_state(Player.State.RUN)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.change_state(Player.State.RUN)
						_player4.position.z = data.playerPositionZ
				"SPRINT":
					if data.playerUsername == _player2.username:
						_player2.change_state(Player.State.SPRINT)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.change_state(Player.State.SPRINT)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.change_state(Player.State.SPRINT)
						_player4.position.z = data.playerPositionZ
				"JUMP":
					if data.playerUsername == _player2.username:
						_player2.change_state(Player.State.JUMP)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.change_state(Player.State.JUMP)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.change_state(Player.State.JUMP)
						_player4.position.z = data.playerPositionZ
				"ROLL":
					if data.playerUsername == _player2.username:
						_player2.change_state(Player.State.ROLL)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.change_state(Player.State.ROLL)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.change_state(Player.State.ROLL)
						_player4.position.z = data.playerPositionZ
				"VICTORY":
					if data.playerUsername == WebSocket.player_username:
						_player2.change_state(Player.State.IDLE)
						_player3.change_state(Player.State.IDLE)
						_player4.change_state(Player.State.IDLE)
						
						_congratulations_label.text = "Parabéns, você completou a corrida!\n\nPosição: %d" % data.playersVictory
						
						_animation_player.play("congratulations")
					elif data.playerUsername == _player2.username:
						_player2.username = ""
						_player2.change_state(Player.State.VICTORY)
						_player2.position.z = data.playerPositionZ
					elif data.playerUsername == _player3.username:
						_player3.username = ""
						_player3.change_state(Player.State.VICTORY)
						_player3.position.z = data.playerPositionZ
					elif data.playerUsername == _player4.username:
						_player4.username = ""
						_player4.change_state(Player.State.VICTORY)
						_player4.position.z = data.playerPositionZ
				"QUIT":
					if data.playerAction == "QUIT":
						if data.playerUsername == _player2.username:
							_player2.username = "Desconectado..."
							_player2.change_state(Player.State.IDLE)
							_player2.position.z = 0.0
						elif data.playerUsername == _player3.username:
							_player3.username = "Desconectado..."
							_player3.change_state(Player.State.IDLE)
							_player3.position.z = 0.0
						elif data.playerUsername == _player4.username:
							_player4.username = "Desconectado..."
							_player4.change_state(Player.State.IDLE)
							_player4.position.z = 0.0
	)
	
	_music_background.play()
	
	TransitionScreen.fade_out()
	
	_game_started_timer.start()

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

func _start_race() -> void:
	_player.change_state(Player.State.SPRINT)
	
	if _player2.username != "" and _player2.username != "Desconectado...":
		_player2.change_state(Player.State.SPRINT)
	
	if _player3.username != "" and _player3.username != "Desconectado...":
		_player3.change_state(Player.State.SPRINT)
	
	if _player4.username != "" and _player4.username != "Desconectado...":
		_player4.change_state(Player.State.SPRINT)

func _update_players_ranking() -> void:
	var players_data: Array[Dictionary] = []
	
	players_data.append({"username": _player.username, "position_z": _player.position.z})
	
	if _player2.username != "" and _player2.username != "Desconectado...":
		players_data.append({"username": _player2.username, "position_z": _player2.position.z})
	
	if _player3.username != "" and _player3.username != "Desconectado...":
		players_data.append({"username": _player3.username, "position_z": _player3.position.z})
	
	if _player4.username != "" and _player4.username != "Desconectado...":
		players_data.append({"username": _player4.username, "position_z": _player4.position.z})
	
	players_data.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return a.position_z > b.position_z
	)
	
	var ranking_text: String = ""
	
	for i: int in range(players_data.size()):
		var position_number: int = i + 1
		var position_emoji: String = _get_position_emoji(position_number)
		
		ranking_text += "%s %s\n" % [position_emoji, players_data[i].username]
	
	_players_names_label.text = ranking_text

func _get_position_emoji(position: int) -> String:
	match position:
		1:
			return "1."
		2:
			return "2."
		3:
			return "3."
		4:
			return "4."
		_:
			return "%dº" % position

func _on_game_started_timer_timeout() -> void:
	if not _game_started:
		var game_event_dto: Dictionary = {
			"event": "PLAYER_ACTION",
			"playerUsername": "",
			"playerAction": "READY",
			"playerState": ""
		}
		
		WebSocket.send_message("GAME_EVENT", game_event_dto)
		
		_game_started_timer.start()

func _on_main_menu_button_pressed() -> void:
	_music_background.stop()
	_main_menu_button.disabled = true
	
	TransitionScreen.fade_in(Constants.Scenes.LOBBY)

func _on_rank_timer_timeout() -> void:
	_update_players_ranking()

func _on_reconnect_button_pressed() -> void:
	_reconnect_button.disabled = true
	_music_background.stop()
	
	TransitionScreen.fade_in(Constants.Scenes.AUTH)
