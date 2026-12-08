@abstract
extends CharacterBody2D
class_name character

@export_group("Nodes")
@export var character_sprite: Sprite2D
@export var animation_player: AnimationPlayer
@export var collision_shape_2d: CollisionShape2D
@export var character_state_machine: state_machine

func play_audio_stream(audio_string_load: String, audio_starting_timestamp: float = 0) -> void:
	var audio_stream := load(audio_string_load)
	
	if audio_stream == null:
		printerr("Audio stream ", audio_string_load, " was null")
		return
	elif audio_stream is not AudioStream:
		printerr(audio_string_load, " was not an audio stream")
		return
	
	var audio_stream_player := AudioStreamPlayer.new()
	add_child(audio_stream_player)
	
	audio_stream_player.stream = audio_stream
	audio_stream_player.play(audio_starting_timestamp)
