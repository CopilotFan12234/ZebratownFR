extends Node
class_name main_game

@export_group("Game")
@export var level_manager: Node
@export var entities: Node2D
@export var systems: Node
@export var player_node: player

func get_level_manager() -> levels_manager:
	return level_manager

func get_entities_pipeline() -> Node2D:
	return entities

func get_game_systems_pipeline() -> Node:
	return systems

func get_player_node() -> player:
	return player_node

@export_group("UI")
@export var player_ui: CanvasLayer
@export var pause_manager: CanvasLayer
@export var debug_overlay: CanvasLayer
