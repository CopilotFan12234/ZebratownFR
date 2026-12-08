extends Node
class_name levels_manager

@export var main_game_level_dependency: main_game
@export var level_root: Node2D
@export var level_switching_timer: Timer
@export var first_level: PackedScene

var current_level: walkable_level
signal next_level_ready

func _ready() -> void:
	GameEvents.load_next_level.connect(_setup_level)
	_setup_level(first_level)


func _set_level(node: base_level) -> void:
	print("Current level before set: ", current_level)
	
	current_level = node
	level_root.add_child(current_level)
	
	print("Current level after set: ", current_level)
	
	next_level_ready.emit()

func _switch_level_to_node(node: walkable_level) -> void:
	current_level.queue_free()
	current_level = null
	
	await get_tree().process_frame
	
	current_level = node
	add_child(current_level)
	
	next_level_ready.emit()

func _setup_level(next_level_packed: PackedScene) -> void:
	print("Load next level!")
	print(next_level_packed)
	
	var next_level := next_level_packed.instantiate()
	
	if next_level as base_level == null:
		push_error("Next level packed", next_level_packed, " was not a level")
		return
	
	if not is_instance_valid(current_level):
		print("Original level set")
		_set_level(next_level)
	else:
		_switch_level_to_node(next_level)
	
	await next_level_ready
	
	print("Current level after level ready: ", current_level)
	current_level._main_game = main_game_level_dependency
