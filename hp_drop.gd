extends Area3D

@onready var health_label: Label = $/root/Main/CanvasLayer/HealthLabel
@onready var audio_stream_player: AudioStreamPlayer = $"/root/Main/AudioStreamPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("playable") and body.health < 100:
		body.health = min(body.health + 10, 100)
		health_label.text = "Health: " + str(snapped(body.health, 1))
		audio_stream_player.play()
		queue_free()
