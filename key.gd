extends Area3D

@onready var canvas_layer: CanvasLayer = $/root/Main/CanvasLayer

var key_icon_scene = preload("res://key_icon.tscn")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D:
		body.keys += 1
		var key_icon = key_icon_scene.instantiate()
		key_icon.position.x = 15 + (body.keys -1) * 100
		key_icon.position.y = 25
		canvas_layer.add_child(key_icon)
		body.key_icons.append(key_icon)
		queue_free()
