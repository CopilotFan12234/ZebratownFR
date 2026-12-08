extends Area2D
class_name exit_area

@export var game_level_entries: level_entries = preload("res://src/levels/data/game_levels.tres")
@export var next_level_identifier: int

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	print("Level to be loaded: ", next_level_identifier)
	print(_load_next_level())

func _on_body_entered(_body: Node) -> void:
	var next_level := _load_next_level()
	
	if next_level == null:
		return
	
	GameEvents.load_next_level.emit(next_level)

func _load_next_level() -> PackedScene:
	var next_level := load(game_level_entries.game_level_entries[next_level_identifier].level_path)
	
	if next_level == null:
		push_error("Next level path was not valid")
		return null
	
	if next_level as PackedScene == null:
		push_error("Next level was not a packed scene")
		next_level.queue_free()
		return null
	
	return next_level
