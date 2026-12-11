extends Istat_using_node
class_name health_manager

@export var max_health: int
@onready var health := max_health

func _ready() -> void:
	node_stat_type = character_stat_type.stat_type.health

func change_health(amount_changed: int) -> void:
	health += amount_changed
