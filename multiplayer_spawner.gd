extends MultiplayerSpawner

@export var network_player = preload("res://player.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	multiplayer.peer_connected.connect(spawn_player)

func spawn_player(id: int) -> void:
	if !multiplayer.is_server():return
	
	print("Server is adding a player with ID of: " + str(id))
	
	var player: Node = network_player.instantiate()
	player.name = str(id)
		
	get_node(spawn_path).call_deferred("add_child", player)

	# get_tree().add_node(player)
