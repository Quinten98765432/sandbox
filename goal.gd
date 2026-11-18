extends Area3D


var explosion_scene = preload("res://explosion.tscn")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("ball"):
		body.queue_free()
		GameState.score += 10
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = body.global_position
