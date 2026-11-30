extends Node

var levels = [
	"res://main_menu.tscn",
	"res://main.tscn", 
	"res://level_2.tscn", 
	"res://endgame.tscn"
]

var current_level = 0

var score = 0
var health = 100
var keys = 0
var key_icons = []

var multiplayer_id: int

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and current_level not in [0, len(levels)-1]:
		if get_tree().paused:
			resume()
		else:
			pause()

func pause():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	GlobalCanvasLayer.get_node("PauseMenu").show()
	get_tree().paused = true
	for node in get_tree().get_nodes_in_group("crosshair"):
		node.hide()

func resume():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	GlobalCanvasLayer.get_node("PauseMenu").hide()
	get_tree().paused = false
	for node in get_tree().get_nodes_in_group("crosshair"):
		node.show()

func next_level():
	current_level += 1
	if current_level >= len(levels):
		current_level = 0
	save_game()
	restart_level()

func save_game():
	var save_data = {
		"level": current_level,
		"score": score,
	}
	var file = FileAccess.open_encrypted_with_pass("res://save.json", FileAccess.WRITE, "MySecretPassword") #change res to user 
	#file.store_var(save_data)
	file.store_string(JSON.stringify(save_data))
	
func load_game():
	var file = FileAccess.open_encrypted_with_pass("res://save.json", FileAccess.READ, "MySecretPassword")
	# var save_data = file.get_var()
	var save_data = JSON.parse_string(file.get_as_text())
	current_level = save_data.level
	score = snapped(save_data.score, 1)
	restart_level()
	

func restart_level():
	keys = 0 
	for icon in key_icons:
		icon.queue_free()
	key_icons.clear()
	get_tree().call_deferred("change_scene_to_file", levels[current_level])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	GlobalCanvasLayer.get_node("ScoreLabel").text = "Score: " + str(score)
	GlobalCanvasLayer.get_node("HealthLabel").text = "Health: " + str(snapped(health, 1))
