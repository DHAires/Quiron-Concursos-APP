class_name Player extends CharacterBody3D

@onready var _tier_label: Label = %TierLabel
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

enum State {
	IDLE,
	RUN,
	SPRINT,
	JUMP,
	ROLL,
	VICTORY
}

var _state: Player.State

var _speed: float = 0.0
var _speed_normal: float = 300.0
var _speed_sprint: float = 480.0

var _has_jumped: bool = false
var _jump_velocity: float = 6

var _tier: int = -1

var username: String = "":
	set(value):
		username = value
		_tier_label.visible = true if username == WebSocket.player_username else false

func _ready() -> void:
	change_state(Player.State.IDLE)

func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	_move(delta)
	
	match _state:
		Player.State.IDLE:
			_idle_state(delta)
		Player.State.RUN:
			_run_state(delta)
		Player.State.SPRINT:
			_sprint_state(delta)
		Player.State.JUMP:
			_jump_state(delta)
		Player.State.ROLL:
			_roll_state(delta)
		Player.State.VICTORY:
			_victory_state(delta)
	
	move_and_slide()

func get_speed() -> float:
	return _speed

func get_tier() -> int:
	return _tier

func set_tier(new_tier: int, tier_name: String) -> void:
	_tier = new_tier
	_tier_label.text = tier_name

func change_state(new_state: Player.State) -> void:
	match new_state:
		Player.State.IDLE:
			_speed = 0
			_animation_player.play("idle")
		Player.State.RUN:
			_speed = _speed_normal
			_animation_player.play("run")
		Player.State.SPRINT:
			_speed = _speed_sprint
			_animation_player.play("sprint")
		Player.State.JUMP:
			if not _state == Player.State.RUN and not _state == Player.State.SPRINT:
				return
			
			_jump()
			
			_has_jumped = true
			_animation_player.play("jump")
		Player.State.ROLL:
			if not _state == Player.State.RUN and not _state == Player.State.SPRINT:
				return
			
			_animation_player.play("roll")
		Player.State.VICTORY:
			_speed = 0
			_animation_player.play("victory")
	
	_state = new_state
	
	if username == WebSocket.player_username:
		_send_state_to_server(new_state)

func _send_state_to_server(state: Player.State) -> void:
	var current_state: String = "IDLE"
	
	match state:
		Player.State.IDLE:
			current_state = "IDLE"
		Player.State.RUN:
			current_state = "RUN"
		Player.State.SPRINT:
			current_state = "SPRINT"
		Player.State.JUMP:
			current_state = "JUMP"
		Player.State.ROLL:
			current_state = "ROLL"
		Player.State.VICTORY:
			current_state = "VICTORY"
	
	var game_event_dto: Dictionary = {
		"event": "PLAYER_ACTION",
		"playerUsername": "",
		"playerAction": current_state,
		"playerPositionZ": position.z
	}
	
	WebSocket.send_message("GAME_EVENT", game_event_dto)

func _idle_state(_delta: float) -> void:
	pass

func _run_state(_delta: float) -> void:
	pass

func _sprint_state(_delta: float) -> void:
	pass

func _jump_state(_delta: float) -> void:
	if _has_jumped:
		_has_jumped = false
	elif is_on_floor():
		if _speed == _speed_normal:
			change_state(Player.State.RUN)
		else:
			change_state(Player.State.SPRINT)

func _roll_state(_delta: float) -> void:
	pass

func _victory_state(_delta: float) -> void:
	pass

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if position.y < 0:
		position.y = 0
		velocity.y = 0

func _move(delta: float) -> void:
	velocity.z = _speed * delta

func _jump() -> void:
	if is_on_floor():
		velocity.y = _jump_velocity

func _on_swipe_detection_swipe_horizontal_down() -> void:
	if username == WebSocket.player_username:
		change_state(Player.State.ROLL)

func _on_swipe_detection_swipe_horizontal_up() -> void:
	if username == WebSocket.player_username:
		change_state(Player.State.JUMP)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"roll":
			if _speed == _speed_normal:
				change_state(Player.State.RUN)
			else:
				change_state(Player.State.SPRINT)
		"victory":
			change_state(Player.State.IDLE)
