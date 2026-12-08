extends walkable_level
class_name default_walkable_level

@export var player_spawn_position: Marker2D

func _get_player_spawn_position() -> Vector2:
	return player_spawn_position.position

func _enter_level() -> void: 
	_player = _main_game.get_player_node()
	
	_place_player()
	_transport_entities_to_main_game_pipeline()
