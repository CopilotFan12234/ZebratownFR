extends character_state
class_name player_state

@export var animation_player_node: AnimationPlayer

func enter_state() -> void:
	super()
	set_process_input(true)

func exit_state() -> void:
	super()
	set_process_input(false)

@warning_ignore("unused_parameter")
func _input(event: InputEvent) -> void:
	pass
