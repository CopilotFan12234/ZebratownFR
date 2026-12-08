extends character
class_name player

var camera: Camera2D

var speed: int = 300

func _physics_process(_delta: float) -> void:
	var input_velocity := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var player_velocity := input_velocity * speed
	
	velocity = player_velocity
	move_and_slide()
