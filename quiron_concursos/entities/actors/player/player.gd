class_name Player extends CharacterBody3D

@export_group("Nodes")
@export var _path_follow: PathFollow3D

@onready var _tier_label: Label = %TierLabel
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

enum State {
	IDLE,
	RUN,
	SPRINT,
	JUMP,
	ROLL,
	DANCE
}

var _state: Player.State

var _speed: float = 0.0
var _speed_normal: float = 10.0
var _speed_sprint: float = 15.0

var _jump_velocity: float = 6

var _tier: int = -1

func _ready() -> void:
	change_state(Player.State.IDLE)

func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	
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
		Player.State.DANCE:
			_dance_state(delta)
	
	move_and_slide()

func get_tier() -> int:
	return _tier

func set_tier(new_tier: int, tier_name: String) -> void:
	_tier = new_tier
	_tier_label.text = tier_name

func change_state(new_state: Player.State) -> void:
	match new_state:
		Player.State.IDLE:
			_animation_player.play("Idle")
		Player.State.RUN:
			_speed = _speed_normal
			_animation_player.play("Jog_Fwd")
		Player.State.SPRINT:
			_speed = _speed_sprint
			_animation_player.play("Sprint")
		Player.State.JUMP:
			if not _state == Player.State.RUN and not _state == Player.State.SPRINT:
				return
			
			_animation_player.play("Jump_Start")
		Player.State.ROLL:
			if not _state == Player.State.RUN and not _state == Player.State.SPRINT:
				return
			
			_animation_player.play("Roll")
		Player.State.DANCE:
			_animation_player.play("Dance")
	
	_state = new_state

func _idle_state(_delta: float) -> void:
	pass

func _run_state(delta: float) -> void:
	_move(delta)

func _sprint_state(delta: float) -> void:
	_move(delta)

func _jump_state(delta: float) -> void:
	_move(delta)

func _roll_state(delta: float) -> void:
	_move(delta)

func _dance_state(_delta: float) -> void:
	pass

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func _jump() -> void:
	if is_on_floor():
		velocity.y = _jump_velocity

func _move(delta: float) -> void:
	_path_follow.progress += _speed * delta

func _on_swipe_detection_swipe_horizontal_down() -> void:
	change_state(Player.State.ROLL)

func _on_swipe_detection_swipe_horizontal_up() -> void:
	change_state(Player.State.JUMP)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"Jump_Start":
			if _speed == _speed_normal:
				change_state(Player.State.RUN)
			else:
				change_state(Player.State.SPRINT)
		"Roll":
			if _speed == _speed_normal:
				change_state(Player.State.RUN)
			else:
				change_state(Player.State.SPRINT)
