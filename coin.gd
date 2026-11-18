extends Area3D

@onready var audio_stream_player: AudioStreamPlayer = GlobalCanvasLayer.get_node("AudioStreamPlayer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.y += delta


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable"):
		queue_free()
		GameState.score += 1
		audio_stream_player.play()
