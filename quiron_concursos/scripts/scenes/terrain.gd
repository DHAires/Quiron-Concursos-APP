extends Node3D

@export_group("Info")
@export var _terrains: Array[PackedScene]

@onready var _player: Player = %Player

var _can_spwan_race: bool = true
var _last_spwan_is_race: bool = false

var _quiz_amount: int = 0
var _terrain_amount: int = 10
var _terrain_generated: int = 0

var _offset: int = 30

func _ready() -> void:
	for i: int in _terrain_amount:
		_spwan_terrain(_terrain_generated * _offset)

func _physics_process(_delta: float) -> void:
	for terrain: Node3D in get_children():
		if terrain.position.z < _player.position.z - 30:
			_spwan_terrain(_terrain_generated * _offset)
			terrain.queue_free()

func _spwan_terrain(offset: float) -> void:
	var new_terrain: Node3D
	
	if _can_spwan_race:
		_can_spwan_race = false
		_last_spwan_is_race = true
		
		new_terrain = _terrains[0].instantiate()
		
		var check_race_area: Area3D = new_terrain.find_child("CheckRaceArea")
		
		check_race_area.body_entered.connect(func(player: Player) -> void:
			if player.username == WebSocket.player_username:
				get_parent().on_terrain_check_race_body_entered(player)
		)
	elif _terrain_generated % 2 == 0 and _quiz_amount < 30 and not _last_spwan_is_race:
		_last_spwan_is_race = false
		
		new_terrain = _terrains[1].instantiate()
		
		_quiz_amount += 1
		
		if _quiz_amount == 10 or _quiz_amount == 20 or _quiz_amount == 30:
			_can_spwan_race = true
	else:
		_last_spwan_is_race = false
		
		new_terrain = _terrains[randi_range(2, 3)].instantiate()
	
	new_terrain.position.z = offset
	
	add_child(new_terrain)
	
	_terrain_generated += 1
