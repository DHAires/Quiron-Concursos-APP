extends Node3D

@onready var _old_tier_label: Label = %OldTierLabel
@onready var _new_tier_label: Label = %NewTierLabel

@onready var _animation_player: AnimationPlayer = %AnimationPlayer

var _tier_list: Array[String] = ["$_STUDENT", "$_TRAINEE", "$_EMPLOYEE"]

func _on_start_race_area_body_entered(player: Player) -> void:
	if player.get_tier() + 1 < _tier_list.size():
		var new_tier: int = player.get_tier() + 1
		player.set_tier(new_tier, _tier_list[new_tier])
		
		if new_tier > 0:
			_old_tier_label.text = _tier_list[new_tier - 1]
			_new_tier_label.text = _tier_list[new_tier]
			
			_animation_player.play("tier_up")
