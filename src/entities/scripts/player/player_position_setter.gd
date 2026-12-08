extends Node

@export var player_owner_node: player

func _ready() -> void:
	GameEvents.set_player_position.connect(_on_set_player_position)

func _on_set_player_position(new_player_position: Vector2) -> void:
	print("Previous player position: ", player_owner_node.position)
	player_owner_node.position = new_player_position
	print("New player position: ", player_owner_node.position)
