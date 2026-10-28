extends Area3D

@onready var score_label: Label = $"/root/Main/CanvasLayer/ScoreLabel"
@onready var audio_stream_player: AudioStreamPlayer = $"/root/Main/AudioStreamPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.y += delta


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable"):
		queue_free()
		body.score += 1
		score_label.text = "Score: " + str(body.score)
		audio_stream_player.play()
