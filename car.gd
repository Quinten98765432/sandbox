extends VehicleBody3D

@onready var brakelights: MeshInstance3D = $AudiS4_body/Brakelights

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	steering = Input.get_axis("move_right", "move_left") * 0.5
	engine_force = Input.get_axis("move_back", "move_forward") * 4100

	if engine_force < 0:
		brakelights.get_active_material(0).emmision_energy_multiplier = 16
	else:
		brakelights.get_active_material(0).emmision_energy_multiplier = 0

	if position.y < -20:
		get_tree().call_deferred("change_scene_to_file", "res://main.tscn")

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			get_tree().call_deferred("change_scene_to_file", "res://main.tscn")
