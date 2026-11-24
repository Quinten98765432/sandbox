extends Control

@onready var score_label: Label = $ScoreLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalCanvasLayer.hide()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	score_label.text = "Final Score: " + str(GameState.score)

func _on_home_button_pressed() -> void:
	GameState.current_level = 0
	GameState.restart_level()
