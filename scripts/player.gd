extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
const GRAVITY = 1200.0

var is_echo := false
var recording := []
var current_frame := 0
var spawn_position := Vector2.ZERO

var move_left_held := false
var move_right_held := false
var jump_pressed := false
var reset_pressed := false
var facing_left := false

@onready var sprite := $Sprite
@onready var collision := $Collision

func _ready():
	spawn_position = global_position
	if is_echo:
		sprite.modulate = Color(0.4, 0.6, 1.0, 0.5)
		set_collision_layer_value(1, false)
		set_collision_layer_value(3, true)

func _unhandled_input(event):
	if is_echo:
		return
	if event is InputEventKey:
		var pressed = event.pressed
		match event.physical_keycode:
			KEY_A, KEY_LEFT:
				move_left_held = pressed
			KEY_D, KEY_RIGHT:
				move_right_held = pressed
			KEY_SPACE, KEY_W, KEY_UP:
				if pressed:
					jump_pressed = true
			KEY_R:
				if pressed:
					reset_pressed = true
			KEY_E:
				if pressed:
					die()

func _physics_process(delta):
	if is_echo:
		_play_echo()
		return

	_record_frame()

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Jump
	if jump_pressed and is_on_floor():
		velocity.y = JUMP_VELOCITY
	jump_pressed = false

	# Horizontal movement
	var direction := 0.0
	if move_left_held:
		direction -= 1.0
	if move_right_held:
		direction += 1.0

	if direction != 0.0:
		velocity.x = direction * SPEED
		facing_left = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * 0.2)

	move_and_slide()

	# Fall death
	if global_position.y > 800:
		die()

	# Reset
	if reset_pressed:
		reset_pressed = false
		get_tree().call_group("game_manager", "full_reset")

func _record_frame():
	recording.append({
		"position": global_position,
		"flip": facing_left,
		"frame": current_frame
	})
	current_frame += 1

func _play_echo():
	if current_frame >= recording.size():
		return

	var data = recording[current_frame]
	global_position = data["position"]
	facing_left = data["flip"]
	current_frame += 1

func die():
	get_tree().call_group("game_manager", "player_died", recording.duplicate(true))
