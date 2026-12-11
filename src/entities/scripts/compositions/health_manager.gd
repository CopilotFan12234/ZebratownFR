extends Node
class_name health_manager

@export var character_health: character_stat_resource

func change_health(health_change: int) -> void:
	character_health.stat_value += health_change
