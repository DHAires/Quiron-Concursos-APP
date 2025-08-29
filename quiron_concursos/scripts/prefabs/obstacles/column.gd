extends Area3D

func _on_body_entered(player: Player) -> void:
	if player.username == WebSocket.player_username:
		player.change_state(Player.State.RUN)
