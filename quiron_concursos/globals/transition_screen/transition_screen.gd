extends CanvasLayer

@export_group("Nodes")
@export var _animation_player: AnimationPlayer

var _next_scene: String

func fade_in(next_scene: String) -> void:
	_next_scene = next_scene
	_animation_player.play("fade_in")

func fade_out() -> void:
	_animation_player.play("fade_out")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"fade_in":
			_animation_player.play("loading")
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file(_next_scene)
