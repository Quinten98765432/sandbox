extends Area3D

@onready var sub_viewport_container: SubViewportContainer = $/root/Main/CanvasLayer/SubViewportContainer

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D:
		body.keys += 1
		sub_viewport_container.show()
		queue_free()
