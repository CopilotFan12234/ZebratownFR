@abstract
extends base_level
class_name walkable_level

@warning_ignore("unused_private_class_variable")
@export var _objects: Node2D
@export var _entities: Node2D
@warning_ignore("unused_private_class_variable")
@export var _exit_area: Area2D

var _player: player

func _ready() -> void:
	_main_game_ready.connect(_enter_level)

func _place_player() -> void:
	if not is_instance_valid(_player):
		print("player was null")
		return
	
	GameEvents.set_player_position.emit(_get_player_spawn_position())

func _transport_entities_to_main_game_pipeline() -> void:
	for entity in _entities.get_children():
		if not is_instance_valid(entity):
			continue
		if not entity is character:
			entity.queue_free()
		_entities.remove_child(entity)
		_main_game.entities.add_child(entity)
	_entities.queue_free()

@abstract func _get_player_spawn_position() -> Vector2
