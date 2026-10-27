extends Area3D
#
#@onready var player: CharacterBody3D = $"/root/Main/Player"
#@onready var score_label: Label = $"/root/Main/CanvasLayer/ScoreLabel"
#
#var explosion_scene = preload("res://explosion.tscn")
#
#func _on_body_entered(body: Node3D) -> void:
#	if body.is_in_group("ball"):
#		body.queue_free()
#	if player:
#		player.score += 10
#		score_label.text = "Score: " + str(player.score)
#	var explosion = explosion_scene.instantiate()
#	explosion.global_position = body.global_position
#	get_tree().current_scene.add_child(explosion)
