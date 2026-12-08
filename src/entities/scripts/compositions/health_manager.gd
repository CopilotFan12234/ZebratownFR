extends Node
class_name health_manager

@export var max_health: int
@onready var health := max_health

func change_health(amount_changed: int) -> void:
	health += amount_changed
