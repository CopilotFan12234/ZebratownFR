extends Node
class_name character_movement_manager

@export var character: CharacterBody2D
@export var speed: float = 300
var character_velocity: Vector2:
	set(character_velocity): 
		character.velocity = character_velocity
	get(): 
		return character_velocity

var position_movement_incrementer: float = 2

var destination_reached: bool:
	set(new_destination_reached_value):
		destination_reached = new_destination_reached_value
		if destination_reached == true:
			destination_reached_signal.emit()

signal destination_reached_signal

## [code]target_velocity[/code] must be mutliplied by speed in parameter.
## [code]lerp[/code] is how much steering is divided by.
func move_with_lerp(target_velocity: Vector2, lerp: float) -> void:
	var current_velocity := character.velocity
	
	target_velocity = target_velocity.normalized() * speed
	
	var steering := target_velocity - current_velocity
	character.velocity += steering / lerp

func brake() -> void:
	character_velocity = Vector2.ZERO

func move_to_target(target_position: Vector2) -> void:
	if target_position == character.position:
		destination_reached = true
	
	var target_velocity := Vector2(move_toward(character.position.x, target_position.x, position_movement_incrementer),
	move_toward(character.position.y, target_position.y, position_movement_incrementer)).normalized() * -1
	
	target_velocity *= speed
	character_velocity = target_velocity
