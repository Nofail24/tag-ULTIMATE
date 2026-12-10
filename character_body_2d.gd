extends CharacterBody2D

@onready var animated_sprite_22d: AnimatedSprite2D = $AnimatedSprite22D
@onready var jump_sound: AudioStreamPlayer = $jumpSound
@onready var bg_music: AudioStreamPlayer2D = $"../BG_MUSIC"

var SPEED1 = 300.0
var JUMP_VELOCITY1 = -600.0
const CROUCH_SPEED1 := 500.0
const CROUCH_JUMP_VELOCITY1 := -250
const SPEED_NORM1 = 300.0
const JUMP_VELOCITY_NORM1 = -600.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump_1") and is_on_floor():
		velocity.y = JUMP_VELOCITY1
		jump_sound.play()
	

	# Movement
	var direction := Input.get_axis("left_1", "right_1")
	if direction:
		velocity.x = direction * SPEED1
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED1)

	# Facing direction (keeps last direction when idle)
	if velocity.x > 0:
		animated_sprite_22d.flip_h = true
	elif velocity.x < 0:
		animated_sprite_22d.flip_h = false

	# Animations (matches your actual animation names)
	if Input.is_action_pressed("down_1"):
		animated_sprite_22d.play("crouch1")
		SPEED1 = CROUCH_SPEED1
		JUMP_VELOCITY1 = CROUCH_JUMP_VELOCITY1
	elif not is_on_floor():
		animated_sprite_22d.play("jump1")
	elif abs(velocity.x) > 1:
		SPEED1 = SPEED_NORM1
		JUMP_VELOCITY1 = JUMP_VELOCITY_NORM1
		animated_sprite_22d.play("run1")
		SPEED1 = SPEED_NORM1
		JUMP_VELOCITY1 = JUMP_VELOCITY_NORM1
	else:
		animated_sprite_22d.play("idle1")
		SPEED1 = SPEED_NORM1
		JUMP_VELOCITY1 = JUMP_VELOCITY_NORM1
	move_and_slide()
