extends Node2D

var echo_recordings := []
var player_scene: PackedScene
var echo_scene: PackedScene
var player: CharacterBody2D
var echoes := []
var spawn_point := Vector2(100, 650)

@onready var echo_count_label := $UI/EchoCount
@onready var hint_label := $UI/HintLabel
@onready var level_name_label := $UI/LevelName

@export var level_display_name := ""

func _ready():
	add_to_group("game_manager")
	player_scene = preload("res://scenes/player.tscn")
	echo_scene = preload("res://scenes/player.tscn")
	spawn_player()
	_update_ui()

func _unhandled_input(event):
	if event is InputEventKey and event.pressed:
		if event.physical_keycode == KEY_ESCAPE:
			get_tree().change_scene_to_file("res://scenes/menu.tscn")

func spawn_player():
	player = player_scene.instantiate()
	player.global_position = spawn_point
	add_child(player)

func spawn_echoes():
	for echo_node in echoes:
		if is_instance_valid(echo_node):
			echo_node.queue_free()
	echoes.clear()

	for rec in echo_recordings:
		var echo = echo_scene.instantiate()
		echo.is_echo = true
		echo.recording = rec
		echo.global_position = spawn_point
		add_child(echo)
		echoes.append(echo)

func player_died(recording: Array):
	echo_recordings.append(recording)
	player.queue_free()
	spawn_echoes()
	spawn_player()
	_update_ui()

func full_reset():
	echo_recordings.clear()
	for echo_node in echoes:
		if is_instance_valid(echo_node):
			echo_node.queue_free()
	echoes.clear()
	if is_instance_valid(player):
		player.queue_free()
	spawn_player()
	# Reset all interactive elements
	get_tree().call_group("doors", "reset")
	get_tree().call_group("timed_switches", "reset")
	_update_ui()

func _update_ui():
	if echo_count_label:
		echo_count_label.text = "Echoes: " + str(echo_recordings.size())
	if hint_label and echo_recordings.size() == 0:
		hint_label.text = "WASD/Arrows to move | Space to jump | E to die | R to reset | ESC for menu\nDie to leave an echo of yourself!"
	elif hint_label:
		hint_label.text = "WASD/Arrows to move | Space to jump | E to die | R to reset | ESC for menu"
	if level_name_label and level_display_name != "":
		level_name_label.text = level_display_name

func level_complete():
	hint_label.text = "LEVEL COMPLETE! Echoes used: " + str(echo_recordings.size()) + "\nPress ESC for level select"
