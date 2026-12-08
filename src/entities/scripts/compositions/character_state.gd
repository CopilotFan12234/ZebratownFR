extends Node
class_name character_state

var can_transition_to: bool = true
var can_transition_from: bool = true

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func exit_state() -> void:
	set_physics_process(false)
	set_process(false)

func enter_state() -> void:
	set_physics_process(true)
	set_process(true)

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	pass

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass
