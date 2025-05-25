class_name Player extends CharacterBody3D

@export_group("Nodes")
@export var _path_follow: PathFollow3D

@onready var _tier_label: Label = %TierLabel
@onready var _animation_player: AnimationPlayer = %AnimationPlayer

enum State {
	IDLE,
	RUN
}

var _state: Player.State

var _speed: float = 10.0
var _jump_velocity: float = 4.5

var _tier: int = -1

func _ready() -> void:
	change_state(Player.State.RUN)

func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	
	match _state:
		Player.State.IDLE:
			_idle_state(delta)
		Player.State.RUN:
			_run_state(delta)
	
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
			_animation_player.play("Jog_Fwd")
	
	_state = new_state

func _idle_state(_delta: float) -> void:
	pass

func _run_state(delta: float) -> void:
	_move(delta)

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func _jump() -> void:
	if _state == Player.State.RUN and is_on_floor():
		velocity.y = _jump_velocity

func _move(delta: float) -> void:
	_path_follow.progress += _speed * delta

func _on_swipe_detection_swipe_horizontal_up() -> void:
	_jump()
