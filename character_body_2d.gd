extends CharacterBody2D

@onready var animated_sprite_2d_1: AnimatedSprite2D = $AnimatedSprite2D2
@onready var jump_sound: AudioStreamPlayer = $jumpSound
@onready var bg_music: AudioStreamPlayer2D = $"../BG_MUSIC"

var SPEED2 = 300.0
var JUMP_VELOCITY2 = -600.0
const CROUCH_SPEED2 := 500.0
const CROUCH_JUMP_VELOCITY2 := -250
const SPEED_NORM2 = 300.0
const JUMP_VELOCITY_NORM2 = -600.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump_1") and is_on_floor():
		velocity.y = JUMP_VELOCITY2
		jump_sound.play()
	

	# Movement
	var direction := Input.get_axis("left_1", "right_1")
	if direction:
		velocity.x = direction * SPEED2
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED2)

	# Facing direction (keeps last direction when idle)
	if velocity.x > 0:
		animated_sprite_2d_2.flip_h = true
	elif velocity.x < 0:
		animated_sprite_2d_2.flip_h = false

	# Animations (matches your actual animation names)
	if Input.is_action_pressed("down_1"):
		animated_sprite_2d_2.play("crouch1")
		SPEED2 = CROUCH_SPEED2
		JUMP_VELOCITY2 = CROUCH_JUMP_VELOCITY2
	elif not is_on_floor():
		animated_sprite_2d_2.play("jump2")
	elif abs(velocity.x) > 1:
		SPEED2 = SPEED_NORM2
		JUMP_VELOCITY2 = JUMP_VELOCITY_NORM2
		animated_sprite_2d_2.play("run2")
		SPEED2 = SPEED_NORM2
		JUMP_VELOCITY2 = JUMP_VELOCITY_NORM2
	else:
		animated_sprite_2d_2.play("idle2")
		SPEED2 = SPEED_NORM2
		JUMP_VELOCITY2 = JUMP_VELOCITY_NORM2
	move_and_slide()
