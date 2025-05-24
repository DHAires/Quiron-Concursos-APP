class_name Player extends CharacterBody3D

@onready var _animation_tree: AnimationTree = %AnimationTree

enum State {
	IDLE,
	RUN,
	JUMP
}

var _state: Player.State

var _speed: float = 5.0
var _jump_velocity: float = 4.5

func _ready() -> void:
	_change_state(Player.State.IDLE)

func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	
	match _state:
		Player.State.IDLE:
			_idle_state(delta)
		Player.State.RUN:
			_run_state(delta)
		Player.State.JUMP:
			_jump_state(delta)
	
	move_and_slide()

func _change_state(new_state: Player.State) -> void:
	_state = new_state
	
	match _state:
		Player.State.IDLE:
			_animation_tree.set("parameters/Movement/transition_request", "Idle")
		Player.State.RUN:
			_animation_tree.set("parameters/Movement/transition_request", "Run")
		Player.State.JUMP:
			pass

func _idle_state(_delta: float) -> void:
	pass

func _run_state(delta: float) -> void:
	_move(delta)

func _jump_state(delta: float) -> void:
	_move(delta)

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func _jump() -> void:
	if is_on_floor():
		velocity.y = _jump_velocity
		_animation_tree.set("parameters/Jump/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func _move(delta: float) -> void:
	velocity.x = _speed * delta
	velocity.z = _speed * delta
