extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_resume_button_pressed() -> void:
	GameState.resume()

func _on_save_button_pressed() -> void:
	GameState.save_game()
	GameState.resume()
	
func _on_load_button_pressed() -> void:
	GameState.load_game()
	GameState.resume()

func _on_restart_button_pressed() -> void:
	GameState.restart_level()
	GameState.resume()
	
func _on_skip_button_pressed() -> void:
	GameState.next_level()

func _on_quit_button_pressed() -> void:
	GameState.save_game()
	get_tree().quit()
