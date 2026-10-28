extends Area3D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var fade

func _on_body_entered(body:Node3D) -> void:
	if body.is_in_group("playable"):
		body.burning = true
		if fade:
			fade.kill()
		audio_stream_player.volume_db = 0
		audio_stream_player.play()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("playable"):
		body.burning = false
		#audio_stream_player.stop()
		fade = create_tween()
		fade.tween_property(audio_stream_player, "volume_db", -100, 2)
