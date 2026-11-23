extends Control

@onready var continue_button: Button = $ContinueButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalCanvasLayer.hide()
	if FileAccess.file_exists("res://save.json"):
		continue_button.show()
	else:
		continue_button.hide()

func _on_new_game_button_pressed() -> void:
	GlobalCanvasLayer.show()
	GameState.score = 0
	GameState.health = 100
	GameState.save_game()
	GameState.next_level()


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_continue_button_pressed() -> void:
	GlobalCanvasLayer.show()
	GameState.load_game()
