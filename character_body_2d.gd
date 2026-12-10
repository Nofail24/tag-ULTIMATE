extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer = $jumpSound
@onready var bg_music: AudioStreamPlayer2D = $"../BG_MUSIC"

var SPEED = 300.0
var JUMP_VELOCITY = -600.0
const CROUCH_SPEED := 500.0
const CROUCH_JUMP_VELOCITY := -250
const SPEED_NORM = 300.0
const JUMP_VELOCITY_NORM = -600.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
	

	# Movement
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Facing direction (keeps last direction when idle)
	if velocity.x > 0:
		animated_sprite_2d.flip_h = true
	elif velocity.x < 0:
		animated_sprite_2d.flip_h = false

	# Animations (matches your actual animation names)
	if Input.is_action_pressed("down"):
		animated_sprite_2d.play("crouch")
		SPEED = CROUCH_SPEED
		JUMP_VELOCITY = CROUCH_JUMP_VELOCITY
	elif not is_on_floor():
		animated_sprite_2d.play("jump")
	elif abs(velocity.x) > 1:
		SPEED = SPEED_NORM
		JUMP_VELOCITY = JUMP_VELOCITY_NORM
		animated_sprite_2d.play("run")
		SPEED = SPEED_NORM
		JUMP_VELOCITY = JUMP_VELOCITY_NORM
	else:
		animated_sprite_2d.play("idle")
		SPEED = SPEED_NORM
		JUMP_VELOCITY = JUMP_VELOCITY_NORM
	move_and_slide()
