extends CanvasLayer

@onready var _loading_label: Label = $MarginContainer/VBoxContainer/LoadingLabel
@onready var _progress_bar: ProgressBar = $MarginContainer/VBoxContainer/ProgressBar

@onready var _animation_player: AnimationPlayer = $AnimationPlayer

var _next_scene: String = ""
var _loading_progress: float = 0.0
var _display_progress: float = 0.0
var _is_loading: bool = false

func fade_in(next_scene: String) -> void:
	_next_scene = next_scene
	_animation_player.play("fade_in")

func fade_out() -> void:
	_animation_player.play("fade_out")

func _load_scene_async() -> void:
	if _is_loading:
		return
	
	_is_loading = true
	_loading_progress = 0.0
	_display_progress = 0.0
	_update_loading_ui()
	
	ResourceLoader.load_threaded_request(_next_scene)
	
	while true:
		var progress_array: Array = []
		var status: ResourceLoader.ThreadLoadStatus = ResourceLoader.load_threaded_get_status(_next_scene, progress_array)
		
		if progress_array.size() > 0:
			_loading_progress = progress_array[0]
		
		_display_progress = lerp(_display_progress, _loading_progress, 0.1)
		_update_loading_ui()
		
		match status:
			ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
				_loading_label.text = "Erro: Recurso inválido"
				_is_loading = false
				return
			ResourceLoader.THREAD_LOAD_IN_PROGRESS:
				await get_tree().process_frame
			ResourceLoader.THREAD_LOAD_FAILED:
				_loading_label.text = "Erro: Falha no carregamento"
				_is_loading = false
				return
			ResourceLoader.THREAD_LOAD_LOADED:
				_loading_progress = 1.0
				
				while _display_progress < 0.999:
					_display_progress = lerp(_display_progress, _loading_progress, 0.2)
					_update_loading_ui()
					await get_tree().process_frame
				
				_update_loading_ui()
				
				var packed_scene: Resource = ResourceLoader.load_threaded_get(_next_scene)
				
				await get_tree().create_timer(0.2).timeout
				
				get_tree().change_scene_to_packed(packed_scene)
				
				_is_loading = false
				return

func _update_loading_ui() -> void:
	_loading_label.text = "Carregando..."
	_progress_bar.value = _display_progress * 100

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"fade_in":
			_animation_player.play("loading")
			await _load_scene_async()
