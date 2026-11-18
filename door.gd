extends Node3D

@onready var label_3d: Label3D = $Label3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_open



func open():
	is_open = true
	label_3d.hide()
	GameState.keys -= 1
	GameState.key_icons.pop_back().queue_free()
	animation_player.play("open")

func _on_proximity_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D and not is_open:
		if GameState.keys > 0:
			label_3d.modulate = Color.WHITE
			label_3d.text = "E: OPEN"
			body.target = self
		else:
			label_3d.modulate = Color.RED
			label_3d.text = "LOCKED"
		label_3d.show()


func _on_proximity_body_exited(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D:
		label_3d.hide()
		if body == self:
			body.target = null


func _on_doorway_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable"):
		GameState.next_level()
