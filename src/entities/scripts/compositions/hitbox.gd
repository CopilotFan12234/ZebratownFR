extends Istat_using_node
class_name hitbox

func _ready() -> void:
	requested_stat_type = character_stat_type.stat_type.strength

func get_damage() -> int:
	if node_stat_value == 0:
		push_error("Hitbox value was 0.")
	
	return node_stat_value
