extends Area2D

@export var linked_door: NodePath
var is_pressed := false
var bodies_on_switch := 0

@onready var sprite := $Sprite

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body is CharacterBody2D:
		bodies_on_switch += 1
		_update_state()

func _on_body_exited(body):
	if body is CharacterBody2D:
		bodies_on_switch -= 1
		_update_state()

func _update_state():
	var was_pressed = is_pressed
	is_pressed = bodies_on_switch > 0

	if is_pressed:
		sprite.modulate = Color.GREEN
	else:
		sprite.modulate = Color.RED

	if is_pressed != was_pressed and linked_door:
		var door = get_node_or_null(linked_door)
		if door:
			if is_pressed:
				door.activate()
			else:
				door.deactivate()
