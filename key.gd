extends Area3D

var key_icon_scene = preload("res://key_icon.tscn")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D:
		GameState.keys += 1
		var key_icon = key_icon_scene.instantiate()
		key_icon.position.x = 15 + (GameState.keys -1) * 100
		key_icon.position.y = 25
		GlobalCanvasLayer.add_child(key_icon)
		GameState.key_icons.append(key_icon)
		queue_free()
