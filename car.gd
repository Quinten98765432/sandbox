extends VehicleBody3D

@onready var brakelights: MeshInstance3D = $AudiS4_body/Brakelights
@onready var chase_camera: Camera3D = $ChaseCamera
@onready var dash_camera: Camera3D = $DashCamera
@onready var speed_label: Label = $"/root/Main/CanvasLayer/SpeedLabel"
@onready var needle: TextureRect = $"/root/Main/CanvasLayer/Speedometer/Needle"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var left_ray: RayCast3D = $LeftRay
@onready var right_ray: RayCast3D = $RightRay
@onready var skid_sound: AudioStreamPlayer = $SkidSound

var track_scene = preload("res://track.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	steering = Input.get_axis("move_right", "move_left") * 0.5
	engine_force = Input.get_axis("move_back", "move_forward") * 4100
	
	var speed = linear_velocity.slide(Vector3.UP).length() * 3.6
	speed_label.text = "Speed: " + str(snapped(speed, 1)) + " kmph"
	needle.rotation_degrees = clamp(-120 + speed * 240 / 150, -120, 120)
	audio_stream_player.pitch_scale = 0.2 + speed * 0.01
	
	var drift = linear_velocity.normalized().dot(global_basis.x)
	print(drift)
	
	if drift > 0.2:
		if not skid_sound.is_playing():
			skid_sound.play()
		
		if left_ray.is_colliding():
			var track = track_scene.instantiate()
			track.position = left_ray.get_collision_point()
			track.position.y += 0.01
			track.basis = Basis.looking_at(linear_velocity)
			get_tree().current_scene.add_child(track)
		
		if right_ray.is_colliding():
			var track = track_scene.instantiate()
			track.position = right_ray.get_collision_point()
			track.position.y += 0.01
			track.basis = Basis.looking_at(linear_velocity)
			get_tree().current_scene.add_child(track)
	
	else:
		skid_sound.stop()
	
	if engine_force < 0:
		brakelights.get_active_material(0).emission_energy_multiplier = 16
	else:
		brakelights.get_active_material(0).emission_energy_multiplier = 0

	if position.y < -20:
		get_tree().call_deferred("change_scene_to_file", "res://main.tscn")

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			get_tree().call_deferred("change_scene_to_file", "res://main.tscn")
			
		elif event.keycode == KEY_1:
			dash_camera.current = true
		elif event.keycode == KEY_2:
			chase_camera.current = true
