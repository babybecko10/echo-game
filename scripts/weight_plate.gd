extends Area2D

var is_pressed := false
var bodies_on_plate := 0

@onready var sprite := $Sprite

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body is CharacterBody2D:
		bodies_on_plate += 1
		_update_state()

func _on_body_exited(body):
	if body is CharacterBody2D:
		bodies_on_plate -= 1
		_update_state()

func _update_state():
	is_pressed = bodies_on_plate > 0
	if is_pressed:
		sprite.modulate = Color.GREEN
	else:
		sprite.modulate = Color.RED
