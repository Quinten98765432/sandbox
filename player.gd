extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const MOUSE_SENSITIVITY = 0.002
const BURN_DAMAGE_PER_SECOND = 50

var score = -20 #0
var health = 100
var burning = false
var vehicle
var target
var keys = 0
var key_icons = []

@onready var camera_pivot: Node3D = $CameraPivot
@onready var spring_arm_3d: SpringArm3D = $CameraPivot/SpringArm3D
@onready var player_mesh: Node3D = $PlayerMesh
@onready var animation_player: AnimationPlayer = $PlayerMesh/YBot/AnimationPlayer
@onready var health_label: Label = $"../CanvasLayer/HealthLabel"
@onready var spawn_point: Node3D = $Spawn_Point
@onready var camera_3d: Camera3D = $CameraPivot/SpringArm3D/Camera3D
@onready var ray_cast_3d: RayCast3D = $CameraPivot/SpringArm3D/Camera3D/RayCast3D

var bullet_scene = preload("res://bullet.tscn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera_3d.current = true

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		camera_pivot.rotation.y = camera_pivot.rotation.y - event.relative.x * MOUSE_SENSITIVITY
		spring_arm_3d.rotation.x = clamp(spring_arm_3d.rotation.x - event.relative.y * MOUSE_SENSITIVITY, -0.7, 0.7)
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventKey and event.pressed and event.keycode == KEY_E:
		if vehicle:
			vehicle.enter(self)
		if target:
			target.open(self)
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var bullet = bullet_scene.instantiate()
		get_tree().current_scene.add_child(bullet)
		bullet.global_position = spawn_point.global_position
		bullet.direction = -camera_3d.global_basis.z
		if ray_cast_3d.is_colliding():
			bullet.direction = spawn_point.global_position.direction_to(ray_cast_3d.get_collision_point())
		bullet.player = self

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if burning:
		health -= delta * BURN_DAMAGE_PER_SECOND
		health_label.text = "Health: " + str(snapped(health, 1))
		
	if health <= 0:
		get_tree().call_deferred("change_scene_to_file", "res://main.tscn")

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (camera_pivot.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		player_mesh.basis = lerp(player_mesh.basis, Basis.looking_at(direction), 10 * delta)
		animation_player.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		animation_player.play("idle")
	if not is_on_floor():
		animation_player.play("jump")


	move_and_slide()

	if position.y < -20:
		get_tree().call_deferred("change_scene_to_file", "res://main.tscn")

	for n in get_slide_collision_count():
		var collision = get_slide_collision(n)
		var body = collision.get_collider()
		if body is RigidBody3D:
			var push_direction = -collision.get_normal()
			body.apply_central_impulse(push_direction)


func _on_area_3d_body_entered(_body: Node3D) -> void:
	pass # Replace with function body.
