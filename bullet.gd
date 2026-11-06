extends Area3D

var speed = 10
var direction = Vector3.ZERO

var player
@onready var score_label: Label = $/root/Main/CanvasLayer/ScoreLabel

var explosion_scene = preload("res://explosion.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction  * speed * delta
	if global_position.distance_to(Vector3.ZERO) > 500:
		queue_free()


func _on_body_entered(body: Node3D) -> void:
	if body is not CharacterBody3D:
		queue_free()
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		explosion.scale *= 0.2
	if body.is_in_group("shootable"):
			body.queue_free()
			player.score += 3
			score_label.text = "Score: " + str(player.score)
			
