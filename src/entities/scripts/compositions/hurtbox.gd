extends Area2D
class_name hurtbox

@export var health_manager_node: health_manager

func _ready() -> void:
	area_entered.connect(_on_area_entered)

func _on_area_entered(hitbox_node: Area2D) -> void:
	health_manager_node.change_health(hitbox_node.node_stat_value)
	print(hitbox_node.node_stat_value)
