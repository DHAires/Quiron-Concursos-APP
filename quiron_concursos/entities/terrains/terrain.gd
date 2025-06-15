extends Node3D

@export_group("Info")
@export var _terrains: Array[PackedScene]

func _ready() -> void:
	var new_terrain: Node3D = _terrains.pick_random().instantiate()
	
	add_child(new_terrain)
