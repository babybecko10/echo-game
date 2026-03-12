extends AnimatableBody2D

@export var move_direction := Vector2(0, -1)
@export var move_distance := 300.0
@export var move_speed := 100.0
@export var requires_weight := false
@export var linked_weight_plate: NodePath

var start_position := Vector2.ZERO
var is_active := false
var progress := 0.0

func _ready():
	start_position = global_position
	if not requires_weight:
		is_active = true

func _physics_process(delta):
	if requires_weight and linked_weight_plate:
		var plate = get_node_or_null(linked_weight_plate)
		if plate:
			is_active = plate.is_pressed

	if is_active:
		progress += (move_speed * delta) / move_distance
		if progress > 1.0:
			progress = 1.0
	else:
		progress -= (move_speed * delta) / move_distance
		if progress < 0.0:
			progress = 0.0

	var target = start_position + move_direction * move_distance * progress
	var motion = target - global_position
	move_and_collide(motion)
