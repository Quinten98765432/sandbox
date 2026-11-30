extends Control

@onready var continue_button: Button = $ContinueButton

const IP_ADDRESS: String = "localhost"
const PORT: int = 31957

var peer: ENetMultiplayerPeer

func start_server() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer
	print("Starting server")
	GameState.multiplayer_id = multiplayer.get_unique_id()
	
	GlobalCanvasLayer.show()
	GameState.score = 0
	GameState.health = 100
	GameState.save_game()
	GameState.next_level()

func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(IP_ADDRESS, PORT)
	multiplayer.multiplayer_peer = peer
	print("Starting client")
	GameState.multiplayer_id = multiplayer.get_unique_id()
	
	GlobalCanvasLayer.show()
	GameState.score = 0
	GameState.health = 100
	GameState.save_game()
	GameState.next_level()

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


func _on_server_pressed() -> void:
	start_server()


func _on_client_pressed() -> void:
	start_client()
