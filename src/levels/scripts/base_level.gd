@abstract
extends Node
class_name base_level

signal _main_game_ready

@warning_ignore("unused_private_class_variable")
var _main_game: main_game:
	set(new_main_game):
		print("Dependency injection for base level!")
		if not is_instance_valid(new_main_game):
			push_error("New main game was invalid")
			return
		
		_main_game = new_main_game
		_main_game_ready.emit()
	get:
		return _main_game

@abstract func _enter_level() -> void

func _exit_level() -> void:
	pass
