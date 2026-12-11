extends Area2D

@export var health_manager: health_manager

func _on_area_entered(possible_hitbox: Area2D) -> void:
	if not possible_hitbox is hitbox:
		push_error("Possible hitbox was not hitbox")
		return
	
	health_manager.change_health(possible_hitbox.strength_stat.stat_value)
