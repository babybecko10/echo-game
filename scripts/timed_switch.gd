extends Area2D

@export var linked_door: NodePath
@export var active_time := 3.0
var is_pressed := false
var timer := 0.0

@onready var sprite := $Sprite

func _ready():
	add_to_group("timed_switches")
	body_entered.connect(_on_body_entered)

func reset():
	is_pressed = false
	timer = 0.0
	sprite.modulate = Color(1, 0, 0, 1)

func _process(delta):
	if is_pressed:
		timer -= delta
		if timer < 1.0:
			sprite.modulate = Color(1.0, 0.5, 0.0, 1.0) if fmod(timer, 0.3) < 0.15 else Color(0.0, 1.0, 0.0, 1.0)
		if timer <= 0.0:
			is_pressed = false
			sprite.modulate = Color(1, 0, 0, 1)
			if linked_door:
				var door = get_node_or_null(linked_door)
				if door:
					door.deactivate()

func _on_body_entered(body):
	if body is CharacterBody2D:
		if not is_pressed:
			is_pressed = true
			sprite.modulate = Color.GREEN
			if linked_door:
				var door = get_node_or_null(linked_door)
				if door:
					door.activate()
		timer = active_time
