extends StaticBody3D

var speed = 5
var direction = Vector3.ZERO
var player

@onready var agent: NavigationAgent3D = $NavigationAgent3D
@onready var health_label: Label = $"/root/Main/CanvasLayer/HealthLabel"
@onready var animation_player: AnimationPlayer = $Robot/AnimationPlayer
@onready var bot: Node3D = $Robot

var explosion_scene = preload("res://explosion.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		agent.target_position = player.global_position
	if not agent.is_navigation_finished():
		direction = global_position.direction_to(agent.get_next_path_position())
		position += direction * speed * delta
		animation_player.play("run")
		bot.basis = Basis.looking_at(-direction)
	else:
		animation_player.play("idle")


func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and (body is CharacterBody3D or body.controllable):
		queue_free()
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = global_position
		explosion.scale *= 0.5
		body.health -= 20
		health_label.text = "Health: " + str(snapped(body.health, 1))


func _on_proximity_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and (body is CharacterBody3D or body.controllable):
		player = body
