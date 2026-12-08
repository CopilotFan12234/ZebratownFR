extends Node
class_name state_machine

@export var current_state: character_state
@export var character_states: Array[character_state]

func _ready() -> void:
	if current_state == null:
		push_error("First state was not assigned")
		return
	
	current_state.enter_state()

func attempt_switch_state(next_state: GDScript) -> void:
	if is_instance_of(current_state, next_state):
		print("Current state was attempted switch state.")
		return
	
	var target_character_state = _get_character_state_node(next_state)
	
	if target_character_state == null:
		push_error("Next state ", target_character_state, " was invalid.")
		return
	
	if !current_state.can_transition_from:
		print("Current state couldn't be transitioned from.")
		return
	
	if !target_character_state.can_transition_to:
		print("Next state couldn't be transitioned to.")
		return
	
	current_state.exit_state()
	current_state = target_character_state
	current_state.enter_state()

func _get_character_state_node(next_state_type: GDScript):
	var target_character_state: character_state
	
	print(next_state_type)
	
	for character_state_instance in character_states:
		print(character_state_instance)
		if is_instance_of(character_state_instance, next_state_type):
			target_character_state = character_state_instance
		
	return target_character_state
