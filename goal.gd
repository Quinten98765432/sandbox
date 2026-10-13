extends Area3D

@onready var player: CharacterBody3D = $"/root/Main/Player"
@onready var score_label: Label = $"../../CanvasLayer/ScoreLabel"

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("ball"):
		body.queue_free()
		player.score += 10
		score_label.text = "Score: " + str(player.score)
