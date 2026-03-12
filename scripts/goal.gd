extends Area2D

@export var next_level_scene: String = ""

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D and not body.is_echo:
		get_tree().call_group("game_manager", "level_complete")
		if next_level_scene != "":
			await get_tree().create_timer(2.0).timeout
			get_tree().change_scene_to_file(next_level_scene)
