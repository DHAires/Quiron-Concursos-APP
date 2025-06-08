extends Node3D

@export_group("Info")
@export var _terrains: Array[PackedScene]

@onready var _player: Player = %Player

var _terrain_amount: int = 10
var _terrain_generated: int = 0

var _offset: int = 29

func _ready() -> void:
	for i: int in _terrain_amount:
		_spwan_terrain(i * _offset)

func _physics_process(delta: float) -> void:
	for terrain: Node3D in get_children():
		terrain.position.z -= _player.get_speed() * delta
		
		if terrain.position.z < -15:
			_spwan_terrain((_terrain_amount - 1) * _offset)
			terrain.queue_free()

func _spwan_terrain(offset: float) -> void:
	var new_terrain: Node3D
	
	if _terrain_generated == 0 or _terrain_generated == 10 or _terrain_generated == 20 or _terrain_generated == 30:
		new_terrain = _terrains[0].instantiate()
		
		var check_race_area: Area3D = new_terrain.find_child("CheckRaceArea")
		
		check_race_area.body_entered.connect(func(player: Player) -> void:
			get_parent().on_terrain_check_race_body_entered(player)
		)
	elif _terrain_generated % 2 == 1:
		new_terrain = _terrains[1].instantiate()
	else:
		new_terrain = _terrains[randi_range(2, 3)].instantiate()
	
	new_terrain.position.z = offset
	
	add_child(new_terrain)
	
	_terrain_generated += 1
