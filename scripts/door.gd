extends StaticBody2D

var is_open := false
@export var required_activations := 1
var current_activations := 0

@onready var sprite := $Sprite
@onready var collision := $Collision

func activate():
	current_activations += 1
	_check_state()

func deactivate():
	current_activations -= 1
	if current_activations < 0:
		current_activations = 0
	_check_state()

func _check_state():
	var should_open = current_activations >= required_activations
	set_open(should_open)

func set_open(open: bool):
	is_open = open
	if is_open:
		sprite.modulate = Color(1, 1, 1, 0.2)
		collision.set_deferred("disabled", true)
	else:
		sprite.modulate = Color(1, 1, 1, 1.0)
		collision.set_deferred("disabled", false)

func reset():
	current_activations = 0
	set_open(false)
