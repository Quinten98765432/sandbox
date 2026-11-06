extends VehicleBody3D

@onready var brakelights: MeshInstance3D = $AudiS4_body/Brakelights
@onready var chase_camera: Camera3D = $ChaseCamera
@onready var dash_camera: Camera3D = $DashCamera
@onready var speed_label: Label = $"/root/Main/CanvasLayer/VehicleHUD/SpeedLabel"
@onready var needle: TextureRect = $"/root/Main/CanvasLayer/VehicleHUD/Speedometer/Needle"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var left_ray: RayCast3D = $LeftRay
@onready var right_ray: RayCast3D = $RightRay
@onready var skid_sound: AudioStreamPlayer = $SkidSound
@onready var health_label: Label = $"/root/Main/CanvasLayer/HealthLabel"
@onready var prompt: Label3D = $Prompt
@onready var crosshair: Label = $"/root/Main/CanvasLayer/Crosshair"
@onready var vehicle_hud: Control = $"/root/Main/CanvasLayer/VehicleHUD"
@onready var player_spawn_point: Node3D = $PlayerSpawnPoint
@onready var smoke: GPUParticles3D = $Smoke


var track_scene = preload("res://track.tscn")
var player_scene = preload("res://player.tscn")

var old_left
var old_right

const BURN_DAMAGE_PER_SECOND = 10

var score = 0
var health = 100
var burning = false
var controllable = false
var hide_prompt = true
var player_health
var fade = create_tween()

# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if controllable:
		if burning:
			health -= delta * BURN_DAMAGE_PER_SECOND
			health_label.text = "Health: " + str(snapped(health, 1))
		if health <= 0:
			get_tree().call_deferred("change_scene_to_file", "res://main.tscn")
		steering = Input.get_axis("move_right", "move_left") * 0.5
		engine_force = Input.get_axis("move_back", "move_forward") * 4100
		
		smoke.amount_ratio = 1 - health/100
		
		var speed = linear_velocity.slide(Vector3.UP).length() * 3.6
		speed_label.text = "Speed: " + str(snapped(speed, 1)) + " kmph"
		needle.rotation_degrees = clamp(-120 + speed * 240 / 150, -120, 120)
		audio_stream_player.pitch_scale = 0.2 + speed * 0.01
		
		var drift = abs(linear_velocity.normalized().dot(global_basis.x))
		
		if drift > 0.1 and speed > 10:
			if not skid_sound.is_playing():
				skid_sound.play()
			
			if left_ray.is_colliding():
				var new_left = left_ray.get_collision_point()
				if old_left:
					var track = track_scene.instantiate()
					track.position = (old_left + new_left)/2
					track.position.y += 0.01
					track.basis = Basis.looking_at(new_left - old_left)
					track.scale.z = (new_left - old_left).length()
					get_tree().current_scene.add_child(track)
				old_left = new_left
			
			if right_ray.is_colliding():
				var new_right = right_ray.get_collision_point()
				if old_right:
					var track = track_scene.instantiate()
					track.position = (old_right + new_right)/2
					track.position.y += 0.01
					track.basis = Basis.looking_at(new_right - old_right)
					track.scale.z = (new_right - old_right).length()
					get_tree().current_scene.add_child(track)
				old_right = new_right
		
		else:
			skid_sound.stop()
			old_left = null
			old_right = null
		
		if engine_force < 0:
			brakelights.get_active_material(0).emission_energy_multiplier = 16
		else:
			brakelights.get_active_material(0).emission_energy_multiplier = 0

		if position.y < -20:
			get_tree().call_deferred("change_scene_to_file", "res://main.tscn")

func _input(event: InputEvent) -> void:
	if controllable:
		if event is InputEventKey and event.pressed:
			if event.keycode == KEY_ESCAPE:
				exit()
				
			elif event.keycode == KEY_1:
				chase_camera.current = true
			elif event.keycode == KEY_2:
				dash_camera.current = true

func enter(player):
	linear_damp = 0
	controllable = true
	chase_camera.current = true
	score = player.score
	player_health = player.health
	health_label.text = "Health: " + str(snapped(health, 1))
	crosshair.hide()
	vehicle_hud.show()
	fade.kill()
	audio_stream_player.volume_db = 0
	player.queue_free()
	
func exit():
	linear_damp = 3
	var player = player_scene.instantiate()
	get_tree().current_scene.add_child(player)
	player.global_position = player_spawn_point.global_position
	controllable = false
	player.score = score
	player.health = player_health
	health_label.text = "Health: " + str(snapped(player.health, 1))
	crosshair.show()
	vehicle_hud.hide()
	fade = create_tween()
	fade.tween_property(audio_stream_player, "volume_db", 0.2, 2)
	fade.tween_property(audio_stream_player, "volume_db", -100, 2)
#	get_tree().current_scene.add_child(player)
	
	
func _on_proximity_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D and body.is_in_group("playable"):
		prompt.show()
		body.vehicle = self
		
func _on_proximity_body_exited(body: Node3D) -> void:
	if body is CharacterBody3D and body.is_in_group("playable"):
		prompt.hide()
		if body.vehicle == self:
			body.vehicle = null
