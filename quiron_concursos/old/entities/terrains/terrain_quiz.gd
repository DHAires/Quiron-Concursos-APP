extends Node3D

static var _amount: int = 0

func _ready() -> void:
	var stone_temple: MeshInstance3D = %StoneTemple
	var ancient_temple: MeshInstance3D = %AncientTemple
	
	if _amount % 2 == 0:
		stone_temple.position.x = -25
		
		ancient_temple.position.x = 27
		ancient_temple.rotation.y = 70
	else:
		stone_temple.position.x = 25
		
		ancient_temple.position.x = -27
		ancient_temple.rotation.y = -70
	
	_amount += 1
