extends character
class_name stat_character

@export var character_stats: Array[character_stat_resource]
@export var stat_using_nodes_root: Node

func _ready() -> void:
	_dependency_inject_stat_using_child_nodes()

func get_stat_resource(stat_type: character_stat_type.stat_type) -> character_stat_resource:
	for character_stat in character_stats:
		if character_stat.stat_identifier == stat_type: 
			return character_stat
		
	return character_stat_nullclass.new()

func get_stat_resource_value(stat_type: character_stat_type.stat_type) -> int:
	var character_stat: character_stat_resource = get_stat_resource(stat_type)
	
	if character_stat is character_stat_nullclass:
		push_error("Stat resource ", stat_type, " was not found at stat character.")
		character_stat.free()
		return 0
	
	return character_stat.stat_value

func _dependency_inject_stat_using_child_nodes() -> void:
	for stat_using_node: Istat_using_node in stat_using_nodes_root.get_children():
		if not stat_using_node == null:
			push_error("State using node child was not a stat using node")
			continue
		
		var requested_stat_resource: character_stat_type.stat_type = stat_using_node.requested_stat_type
		var stat_resource_returned := get_stat_resource(requested_stat_resource)
		
		if stat_resource_returned is character_stat_nullclass:
			push_error("Requested stat couldn't be found")
			continue
		
		stat_using_node.node_stat_value = stat_resource_returned.stat_value
