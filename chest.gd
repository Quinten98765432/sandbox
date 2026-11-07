extends Area3D

@onready var animation_player: AnimationPlayer = $Chest2/AnimationPlayer
@onready var sub_viewport_container: SubViewportContainer = $/root/Main/CanvasLayer/SubViewportContainer
@onready var label_3d: Label3D = $Label3D

var is_open

func open(body):
	is_open = true
	label_3d.hide()
	body.keys -= 1
	body.score += 10
	animation_player.play("open")
	if body.keys <= 0:
		sub_viewport_container.hide()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D and not is_open:
		if body.keys > 0:
			label_3d.modulate = Color.WHITE
			label_3d.text = "E: OPEN"
			body.target = self

		else:
			label_3d.modulate = Color.RED
			label_3d.text = "LOCKED"
		label_3d.show()


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("playable") and body is CharacterBody3D:
		label_3d.hide()
		if body == self:
			body.target = null
